SHELL := /bin/bash

FRONTEND_PORT := 8000
BACKEND_PORT := 8001
LOG_DIR := logs

.DEFAULT_GOAL := help

help: ## 查看可用命令
	@echo "可用命令:"
	@grep -E '^[a-zA-Z0-9_.-]+:.*##' "Makefile" | awk -F':.*##' '{printf "  %-22s %s\n", $$1, $$2}'

start: start-backend start-frontend ## 启动前后端

stop: stop-frontend stop-backend ## 停止前后端

restart: stop start ## 重启前后端

status: ## 查看端口占用状态
	@echo "frontend:"
	@lsof -nP -iTCP:$(FRONTEND_PORT) -sTCP:LISTEN || true
	@echo "backend:"
	@lsof -nP -iTCP:$(BACKEND_PORT) -sTCP:LISTEN || true

start-frontend: ## 启动前端（会先杀掉占用端口进程）
	@$(MAKE) stop-frontend
	@mkdir -p "$(LOG_DIR)"
	@nohup bash -lc "cd \"frontend\" && PORT=$(FRONTEND_PORT) yarn start" > "$(LOG_DIR)/frontend.log" 2>&1 &
	@echo "frontend started on http://localhost:$(FRONTEND_PORT)"

stop-frontend: ## 停止前端（按端口查找并结束进程）
	@pid=$$(lsof -nP -iTCP:$(FRONTEND_PORT) -sTCP:LISTEN -t || true); \
	if [ -n "$$pid" ]; then \
	  echo "stopping frontend pid $$pid"; \
	  kill $$pid; \
	else \
	  echo "frontend not running"; \
	fi

start-backend: ## 启动后端（会先杀掉占用端口进程）
	@$(MAKE) stop-backend
	@mkdir -p "$(LOG_DIR)"
	@nohup bash -lc "cd \"backend\" && uv run uvicorn app.main:app --port $(BACKEND_PORT) --reload" > "$(LOG_DIR)/backend.log" 2>&1 &
	@echo "backend started on http://127.0.0.1:$(BACKEND_PORT)"

stop-backend: ## 停止后端（按端口查找并结束进程）
	@pid=$$(lsof -nP -iTCP:$(BACKEND_PORT) -sTCP:LISTEN -t || true); \
	if [ -n "$$pid" ]; then \
	  echo "stopping backend pid $$pid"; \
	  kill $$pid; \
	else \
	  echo "backend not running"; \
	fi

logs: ## 查看前后端最近 200 行日志
	@echo "===== frontend (last 200) ====="
	@tail -n 200 "$(LOG_DIR)/frontend.log" 2>/dev/null || echo "no frontend log"
	@echo "===== backend (last 200) ====="
	@tail -n 200 "$(LOG_DIR)/backend.log" 2>/dev/null || echo "no backend log"

logs-follow: ## 持续跟随前后端日志
	@tail -n 200 -f "$(LOG_DIR)/frontend.log" "$(LOG_DIR)/backend.log"

logs-frontend: ## 查看前端最近 200 行日志
	@tail -n 200 "$(LOG_DIR)/frontend.log" 2>/dev/null || echo "no frontend log"

logs-frontend-follow: ## 持续跟随前端日志
	@tail -n 200 -f "$(LOG_DIR)/frontend.log"

logs-backend: ## 查看后端最近 200 行日志
	@tail -n 200 "$(LOG_DIR)/backend.log" 2>/dev/null || echo "no backend log"

logs-backend-follow: ## 持续跟随后端日志
	@tail -n 200 -f "$(LOG_DIR)/backend.log"

.PHONY: help start stop restart status start-frontend stop-frontend start-backend stop-backend logs logs-follow logs-frontend logs-frontend-follow logs-backend logs-backend-follow
