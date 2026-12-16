package gincore

import (
	stdctx "context"

	"go.uber.org/zap"

	"v.src.corp.qihoo.net/soweb/go-lego/pkg/trace"
)

type Trace = trace.T

type StdContext struct {
	stdctx.Context
	Trace
	*zap.Logger
}

func DisableTrace(c Context) { c.(*context).disableTrace() }
