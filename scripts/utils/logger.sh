#!/usr/bin/env bash
# Utility: Standardized Logging
# Description: Centralized logging functions for all scripts

# Log levels
readonly LOG_LEVEL_DEBUG=0
readonly LOG_LEVEL_INFO=1
readonly LOG_LEVEL_WARN=2
readonly LOG_LEVEL_ERROR=3
readonly LOG_LEVEL_CRITICAL=4

# Current log level (can be overridden with LOG_LEVEL env var)
CURRENT_LOG_LEVEL=${LOG_LEVEL:-$LOG_LEVEL_INFO}

# Colors
readonly COLOR_DEBUG='\033[0;36m'   # Cyan
readonly COLOR_INFO='\033[0;32m'    # Green
readonly COLOR_WARN='\033[1;33m'    # Yellow
readonly COLOR_ERROR='\033[0;31m'   # Red
readonly COLOR_CRITICAL='\033[1;31m' # Bold Red
readonly COLOR_RESET='\033[0m'

# Log directory
LOG_DIR="${LOG_DIR:-$HOME/redteam/logs}"
mkdir -p "$LOG_DIR"

# Log file
LOG_FILE="${LOG_FILE:-$LOG_DIR/redteam-$(date +%Y%m%d).log}"

# Get timestamp
timestamp() {
    date +"%Y-%m-%d %H:%M:%S"
}

# Get caller information
get_caller() {
    local caller_line="${BASH_LINENO[2]}"
    local caller_file="${BASH_SOURCE[3]##*/}"
    echo "[$caller_file:$caller_line]"
}

# Write to log file
write_log() {
    local level="$1"
    local message="$2"
    local caller="$3"
    
    echo "[$(timestamp)] [$level] $caller $message" >> "$LOG_FILE"
}

# Log debug message
log_debug() {
    if [ "$CURRENT_LOG_LEVEL" -le "$LOG_LEVEL_DEBUG" ]; then
        local caller=$(get_caller)
        echo -e "${COLOR_DEBUG}[DEBUG]${COLOR_RESET} $1" >&2
        write_log "DEBUG" "$1" "$caller"
    fi
}

# Log info message
log_info() {
    if [ "$CURRENT_LOG_LEVEL" -le "$LOG_LEVEL_INFO" ]; then
        local caller=$(get_caller)
        echo -e "${COLOR_INFO}[INFO]${COLOR_RESET} $1"
        write_log "INFO" "$1" "$caller"
    fi
}

# Log warning message
log_warn() {
    if [ "$CURRENT_LOG_LEVEL" -le "$LOG_LEVEL_WARN" ]; then
        local caller=$(get_caller)
        echo -e "${COLOR_WARN}[WARN]${COLOR_RESET} $1" >&2
        write_log "WARN" "$1" "$caller"
    fi
}

# Log error message
log_error() {
    if [ "$CURRENT_LOG_LEVEL" -le "$LOG_LEVEL_ERROR" ]; then
        local caller=$(get_caller)
        echo -e "${COLOR_ERROR}[ERROR]${COLOR_RESET} $1" >&2
        write_log "ERROR" "$1" "$caller"
    fi
}

# Log critical message and exit
log_critical() {
    local caller=$(get_caller)
    echo -e "${COLOR_CRITICAL}[CRITICAL]${COLOR_RESET} $1" >&2
    write_log "CRITICAL" "$1" "$caller"
    exit 1
}

# Log with custom level
log() {
    local level="$1"
    shift
    local message="$*"
    
    case "$level" in
        DEBUG) log_debug "$message" ;;
        INFO) log_info "$message" ;;
        WARN) log_warn "$message" ;;
        ERROR) log_error "$message" ;;
        CRITICAL) log_critical "$message" ;;
        *) log_error "Unknown log level: $level" ;;
    esac
}

# Log execution of command
log_exec() {
    log_info "Executing: $*"
    "$@"
    local exit_code=$?
    
    if [ $exit_code -eq 0 ]; then
        log_info "Command succeeded: $*"
    else
        log_error "Command failed (exit $exit_code): $*"
    fi
    
    return $exit_code
}

# Export functions
export -f timestamp
export -f log_debug
export -f log_info
export -f log_warn
export -f log_error
export -f log_critical
export -f log
export -f log_exec
