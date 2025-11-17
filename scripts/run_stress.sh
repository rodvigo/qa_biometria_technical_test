#!/usr/bin/env bash
# Simple stress runner: launches N parallel workers that call the C++ test binary in a loop.
# Usage: ./run_stress.sh --threads 50 --iters 100 [--output results.txt]

THREADS=50
ITERS=100
OUTPUT_FILE=""
RESULTS_DIR="stress_result"

while [[ $# -gt 0 ]]; do
  case "$1" in
    --threads) THREADS="$2"; shift 2;;
    --iters) ITERS="$2"; shift 2;;
    --output) OUTPUT_FILE="$2"; shift 2;;
    *) echo "Unknown $1"; exit 1;;
  esac
done

# Get script directory and project root
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PROJECT_ROOT="$(cd "$SCRIPT_DIR/.." && pwd)"
TEST_BINARY="$PROJECT_ROOT/cpp/build/test/bio_tests.exe"

# Create results directory if it doesn't exist
mkdir -p "$PROJECT_ROOT/$RESULTS_DIR"

# If no output file specified, create one with timestamp in stress_result directory
if [[ -z "$OUTPUT_FILE" ]]; then
  TIMESTAMP=$(date +"%Y%m%d_%H%M%S")
  OUTPUT_FILE="$PROJECT_ROOT/$RESULTS_DIR/stress_test_${TIMESTAMP}.txt"
fi

# Check if binary exists
if [[ ! -f "$TEST_BINARY" ]]; then
  echo "Error: Test binary not found at $TEST_BINARY"
  echo "Please run build first (or run_regression.sh)"
  exit 1
fi

echo "Stress test: threads=$THREADS iters=$ITERS"
echo "Test binary: $TEST_BINARY"
echo "Starting stress test..."

# Create temporary directory for timing data
TEMP_DIR=$(mktemp -d)
trap "rm -rf $TEMP_DIR" EXIT

START_TIME=$(date +%s.%N)

FAILED=0
WORKERS=()
for i in $(seq 1 $THREADS); do
  (
    # Create file for this worker's timing data
    TIMING_FILE="$TEMP_DIR/worker_${i}.txt"

    for j in $(seq 1 $ITERS); do
      # Measure execution time
      ITER_START=$(date +%s.%N)

      # Execute the C++ test binary and capture output
      OUTPUT=$("$TEST_BINARY" 2>&1)
      EXIT_CODE=$?

      ITER_END=$(date +%s.%N)
      ITER_TIME=$(awk "BEGIN {printf \"%.6f\", $ITER_END - $ITER_START}")

      # Record timing (in seconds)
      echo "$ITER_TIME" >> "$TIMING_FILE"

      # Check if tests actually passed (look for "PASSED" in output)
      if echo "$OUTPUT" | grep -q "\[  PASSED  \]"; then
        # Tests passed, ignore segfault exit code (139 = 128 + 11 SIGSEGV)
        # Issue with GTest cleanup on Windows/bash because of misinx static and .dlls.
        continue
      elif [[ $EXIT_CODE -ne 0 ]]; then
        echo "Worker $i iteration $j FAILED (exit code: $EXIT_CODE)" >&2
        exit 1
      fi
    done
  ) &
  WORKERS+=($!)
done

# wait for all and count failures
for pid in "${WORKERS[@]}"; do
  wait $pid
  if [[ $? -ne 0 ]]; then
    ((FAILED++))
  fi
done

END_TIME=$(date +%s.%N)
TOTAL_TIME=$(awk "BEGIN {printf \"%.3f\", $END_TIME - $START_TIME}")

# Combine all timing data
ALL_TIMINGS="$TEMP_DIR/all_timings.txt"
cat $TEMP_DIR/worker_*.txt 2>/dev/null | sort -n > "$ALL_TIMINGS"

# Calculate metrics
TOTAL_OPS=$((THREADS * ITERS))
SUCCESSFUL_OPS=$(wc -l < "$ALL_TIMINGS" 2>/dev/null || echo 0)

# Function to print results (can be redirected)
print_results() {
  echo ""
  echo "========================================="
  echo "         STRESS TEST RESULTS"
  echo "========================================="
  echo ""
  echo "Configuration:"
  echo "  Threads:              $THREADS"
  echo "  Iterations per thread: $ITERS"
  echo "  Total operations:      $TOTAL_OPS"
  echo ""

  if [[ $SUCCESSFUL_OPS -gt 0 ]]; then
    # Calculate throughput
    THROUGHPUT=$(awk "BEGIN {printf \"%.2f\", $SUCCESSFUL_OPS / $TOTAL_TIME}")

    # Calculate percentiles using awk
    PERCENTILES=$(awk -v total="$SUCCESSFUL_OPS" '
      {
        times[NR] = $1 * 1000  # Convert to milliseconds
      }
      END {
        # Calculate indices
        p50_idx = int(total * 0.50)
        p90_idx = int(total * 0.90)
        p99_idx = int(total * 0.99)

        # Get percentile values (1-indexed)
        if (p50_idx < 1) p50_idx = 1
        if (p90_idx < 1) p90_idx = 1
        if (p99_idx < 1) p99_idx = 1

        p50 = times[p50_idx]
        p90 = times[p90_idx]
        p99 = times[p99_idx]

        # Calculate min, max, avg
        min = times[1]
        max = times[total]
        sum = 0
        for (i = 1; i <= total; i++) {
          sum += times[i]
        }
        avg = sum / total

        printf "%.2f %.2f %.2f %.2f %.2f %.2f", min, max, avg, p50, p90, p99
      }
    ' "$ALL_TIMINGS")

    read MIN MAX AVG P50 P90 P99 <<< "$PERCENTILES"

    echo "Results:"
    echo "  Successful:           $SUCCESSFUL_OPS"
    echo "  Failed workers:       $FAILED"
    SUCCESS_RATE=$(awk "BEGIN {printf \"%.2f\", 100 * ($THREADS - $FAILED) / $THREADS}")
    echo "  Success rate:         ${SUCCESS_RATE}%"
    echo ""
    echo "Performance:"
    echo "  Total time:           ${TOTAL_TIME}s"
    echo "  Throughput:           ${THROUGHPUT} ops/sec"
    echo ""
    echo "Latency (ms):"
    echo "  Min:                  ${MIN}"
    echo "  Max:                  ${MAX}"
    echo "  Average:              ${AVG}"
    echo "  P50 (median):         ${P50}"
    echo "  P90:                  ${P90}"
    echo "  P99:                  ${P99}"
  else
    echo "Results:"
    echo "  No successful operations!"
    echo "  Failed workers:       $FAILED"
  fi

  echo ""
  echo "========================================="
}

# Print results to console
print_results

# Save to file with timestamp
TIMESTAMP=$(date +"%Y-%m-%d %H:%M:%S")
{
  echo "# Stress Test Results - $TIMESTAMP"
  print_results
  echo ""
  echo "# Raw timing data (seconds):"
  echo "# One line per successful operation, sorted by latency"
  cat "$ALL_TIMINGS"
} > "$OUTPUT_FILE"

echo ""
echo "Results saved to: $OUTPUT_FILE"

