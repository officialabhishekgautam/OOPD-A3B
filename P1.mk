CXX = g++
# Base flags
CXXFLAGS = -std=c++11 -Wall -I/usr/include
LDFLAGS = -lboost_date_time -lboost_system

# Debug flags
DEBUG_FLAGS = -g3 -O0 -DDEBUG
# Optimize flags
OPTIMIZE_FLAGS = -O3 -march=native -DNDEBUG

# Targets
TARGET = task_scheduler
TARGET_DEBUG = $(TARGET)_debug
TARGET_OPTIMIZE = $(TARGET)_optimize
SRCS = program1.cpp

# Default build (regular)
$(TARGET): $(SRCS)
	$(CXX) $(CXXFLAGS) $(SRCS) -o $(TARGET) $(LDFLAGS)

# Debug build
debug: $(SRCS)
	$(CXX) $(CXXFLAGS) $(DEBUG_FLAGS) $(SRCS) -o $(TARGET_DEBUG) $(LDFLAGS)
	@echo "Debug build completed: $(TARGET_DEBUG)"

# Optimized build
optimize: $(SRCS)
	$(CXX) $(CXXFLAGS) $(OPTIMIZE_FLAGS) $(SRCS) -o $(TARGET_OPTIMIZE) $(LDFLAGS)
	@echo "Optimized build completed: $(TARGET_OPTIMIZE)"

# Build all versions
all: $(TARGET) debug optimize
	@echo "All builds completed"

.PHONY: clean debug optimize all test_paths

clean:
	rm -f $(TARGET) $(TARGET_DEBUG) $(TARGET_OPTIMIZE)

test_paths:
	@echo "Testing Boost header paths..."
	@test -f /usr/include/boost/heap/fibonacci_heap.hpp || echo "fibonacci_heap.hpp not found"
	@test -f /usr/include/boost/date_time/posix_time/posix_time.hpp || echo "posix_time.hpp not found"

# Help target
help:
	@echo "Available targets:"
	@echo "  make          - Build regular version"
	@echo "  make debug    - Build debug version (-g3 -O0)"
	@echo "  make optimize - Build optimized version (-O3)"
	@echo "  make all      - Build all versions"
	@echo "  make clean    - Remove all built files"
	@echo "  make help     - Show this help message"
	@echo "  make test_paths - Test if required headers exist"