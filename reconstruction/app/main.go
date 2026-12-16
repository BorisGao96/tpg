package main

import (
	"context"
	"fmt"
	"net/http"
	"time"

	"app/configs"
	"app/internal/pkg/db"
	"app/internal/router"

	"go.uber.org/zap"
	"go.uber.org/zap/zapcore"

	"v.src.corp.qihoo.net/soweb/go-lego/pkg/env"
	"v.src.corp.qihoo.net/soweb/go-lego/pkg/logger"
	"v.src.corp.qihoo.net/soweb/go-lego/pkg/shutdown"
)

func main() {
	configs.Init()
	domain := fmt.Sprintf("%s[%s]", "tpg_common_service", env.Value())
	cnf := *configs.GetConfig()
	logger, err := logger.NewJSONLogger(
		logger.WithField("domain", domain),
		logger.WithTimeLayout("2006-01-02 15:04:05"),
		logger.WithInfoLevel(),
		logger.WithSentry(cnf.Sentry.Dsn, zapcore.ErrorLevel),
	)
	if err != nil {
		panic(err)
	}
	defer func9(logger)
	srv, err := router.NewHTTPServer(logger)
	if err != nil {
		panic(err)
	}
	httpSrv := &http.Server{
		Addr:    ":8001",
		Handler: srv.Mux,
	}
	go func1(httpSrv, logger)
	hook := shutdown.NewHook()
	hook.Close(
		func() { func2(httpSrv, logger) },
		func() { func3(srv, logger) },
		func() { func4(srv, logger) },
	)
}

func func1(httpSrv *http.Server, logger *zap.Logger) {
	err := httpSrv.ListenAndServe()
	if err != nil && err != http.ErrServerClosed {
		logger.Fatal("http server startup err", zap.Error(err))
	}
}

func func2(httpSrv *http.Server, logger *zap.Logger) {
	ctx, cancel := context.WithTimeout(context.Background(), 10*time.Second)
	defer cancel()
	err := httpSrv.Shutdown(ctx)
	if err != nil {
		logger.Error("server shutdown err", zap.Error(err))
	} else {
		logger.Info("server shutdown success")
	}
}

func func3(srv *router.Server, logger *zap.Logger) {
	repo, _ := srv.Db.(db.Repo)
	if repo == nil {
		return
	}
	err := repo.DbwClose()
	if err != nil {
		logger.Error("dbw close err", zap.Error(err))
	} else {
		logger.Info("dbw close success")
	}
	err = repo.DbrClose()
	if err != nil {
		logger.Error("dbr close err", zap.Error(err))
	} else {
		logger.Info("dbr close success")
	}
}

func func4(srv *router.Server, logger *zap.Logger) {
	repo := srv.Cache
	if repo == nil {
		return
	}
	err := repo.Close()
	if err != nil {
		logger.Error("cache close err", zap.Error(err))
	} else {
		logger.Info("cache close success")
	}
}

func func9(logger *zap.Logger) {
	logger.Sync()
}
