/* P06FunctionExport.java — P06 function-batch semantic analysis exporter.
 *
 * Runs headless against the identity-pinned Ghidra project used to build
 * disassembly DB v1.2 (read-only: the program is never modified or saved).
 *
 * For each requested function entry address this script writes, into the
 * given output directory named FUNC-<hex entry>:
 *   - disassembly.asm       : Ghidra listing text (addr | bytes | mnemonic operands)
 *   - pseudocode_ghidra.c   : Ghidra decompiler C output (E2 evidence; NOT source truth)
 *
 * Usage (headless):
 *   analyzeHeadless <proj_dir> tpg_app -process app -noanalysis -readOnly \
 *     -scriptPath automation/exporters/ghidra_scripts \
 *     -postScript P06FunctionExport.java <outdir> <addr1> [addr2 ...]
 */
import ghidra.app.script.GhidraScript;
import ghidra.app.decompiler.DecompInterface;
import ghidra.app.decompiler.DecompileOptions;
import ghidra.app.decompiler.DecompileResults;
import ghidra.program.model.address.Address;
import ghidra.program.model.listing.Function;
import ghidra.program.model.listing.Instruction;
import ghidra.program.model.listing.InstructionIterator;
import ghidra.program.model.listing.Listing;
import ghidra.program.model.symbol.SourceType;
import ghidra.util.task.ConsoleTaskMonitor;

import java.io.File;
import java.io.PrintWriter;
import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.nio.file.Paths;

public class P06FunctionExport extends GhidraScript {

    private static String hexAddr(Address a) {
        return String.format("0x%x", a.getOffset());
    }

    private static String hexBytes(byte[] b) {
        StringBuilder sb = new StringBuilder();
        for (byte x : b) {
            sb.append(String.format("%02x", x));
        }
        return sb.toString();
    }

    @Override
    public void run() throws Exception {
        String[] args = getScriptArgs();
        if (args.length < 2) {
            throw new IllegalArgumentException("usage: P06FunctionExport.java <outdir> <addr1> [addr2 ...]");
        }
        File outRoot = new File(args[0]);
        if (!outRoot.exists() && !outRoot.mkdirs()) {
            throw new IllegalStateException("cannot create outdir: " + outRoot);
        }

        DecompInterface decomp = new DecompInterface();
        decomp.setOptions(new DecompileOptions());
        decomp.openProgram(currentProgram);
        if (!decomp.openProgram(currentProgram)) {
            throw new IllegalStateException("decompiler openProgram failed: " + decomp.getLastMessage());
        }

        Listing listing = currentProgram.getListing();
        int ok = 0, fail = 0;

        for (int i = 1; i < args.length; i++) {
            Address entry = toAddr(args[i]);
            Function f = getFunctionContaining(entry);
            if (f == null) {
                println("EXPORT-FAIL " + args[i] + " : no function containing address");
                fail++;
                continue;
            }
            Address ep = f.getEntryPoint();
            String fid = "FUNC-" + hexAddr(ep);
            File dir = new File(outRoot, fid);
            if (!dir.exists() && !dir.mkdirs()) {
                throw new IllegalStateException("cannot create funcdir: " + dir);
            }

            // ---- disassembly listing ----
            StringBuilder asm = new StringBuilder();
            int nInstr = 0;
            InstructionIterator it = listing.getInstructions(f.getBody(), true);
            while (it.hasNext()) {
                Instruction ins = it.next();
                String bytes;
                try {
                    bytes = hexBytes(ins.getBytes());
                } catch (Exception e) {
                    bytes = "????????";
                }
                asm.append(ins.getAddress()).append("  ")
                   .append(String.format("%-22s", bytes)).append("  ")
                   .append(ins.toString()).append("\n");
                nInstr++;
            }

            String asmHeader = "// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)\n"
                    + "// function: " + f.getName(true) + "\n"
                    + "// function_id: " + fid + "\n"
                    + "// entry: " + hexAddr(ep) + "  body_end(excl): "
                    + hexAddr(f.getBody().getMaxAddress()) + "\n"
                    + "// instructions: " + nInstr + "\n\n";
            // ---- decompiler pseudocode ----
            DecompileResults res = decomp.decompileFunction(f, 180, new ConsoleTaskMonitor());
            String c;
            String status;
            if (res != null && res.decompileCompleted()) {
                c = res.getDecompiledFunction() != null
                        ? res.getDecompiledFunction().getC()
                        : null;
                status = (c != null && !c.isEmpty()) ? "OK" : "EMPTY_OUTPUT";
            } else {
                c = null;
                status = "FAILED: " + (res != null ? res.getErrorMessage() : "null result");
            }
            String cBody = (c != null && !c.isEmpty())
                    ? c
                    : "// DECOMPILE " + status + "\n// no reliable pseudocode produced (see AGENTS §7.1 F05 rule)\n";

            String cHeader = "// pseudocode_ghidra.c — Ghidra 12.2 decompiler output (E2 evidence)\n"
                    + "// NOT reconstructed source; readability aid only (AGENTS §6/§10).\n"
                    + "// function: " + f.getName(true) + "  (" + fid + ", entry " + hexAddr(ep) + ")\n\n";

            byte[] asmBytes = (asmHeader + asm).getBytes(StandardCharsets.UTF_8);
            Files.write(dir.toPath().resolve("disassembly.asm"), asmBytes);
            byte[] cBytes = (cHeader + cBody).getBytes(StandardCharsets.UTF_8);
            Files.write(dir.toPath().resolve("pseudocode_ghidra.c"), cBytes);

            println("EXPORT-OK " + fid + " name=" + f.getName(true)
                    + " instrs=" + nInstr + " decompile=" + status);
            ok++;
        }

        decomp.dispose();
        println("EXPORT-SUMMARY ok=" + ok + " fail=" + fail);
    }
}
