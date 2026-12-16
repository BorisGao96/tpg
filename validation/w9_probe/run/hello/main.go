package main

type KV struct{ a int; b string }

func main() {
	m := map[KV]int{}
	k := KV{1, "x"}
	m[k] = 1
	if _, ok := m[KV{1, "x"}]; ok {
		println("hit")
	}
}
