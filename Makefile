CXX = g++
CXXFLAGS = -std=c++11 -Wall -Wextra -pedantic -g -Iinclude

BUILD_DIR = build

APP_SRCS = src/apps/main.cpp src/lib/GNSS.cpp src/lib/lshgraph.cpp src/lib/mrng.cpp src/lib/utils.cpp src/lib/hashing.cpp
APP_OBJS = $(addprefix $(BUILD_DIR)/,$(notdir $(APP_SRCS:.cpp=.o)))
TARGET = main

LSH_SRCS = src/apps/lsh.cpp src/lib/utils.cpp src/lib/hashing.cpp
LSH_OBJS = $(addprefix $(BUILD_DIR)/,$(notdir $(LSH_SRCS:.cpp=.o)))

CLUSTER_SRCS = src/apps/clustering.cpp src/lib/cluster.cpp src/lib/utils.cpp
CLUSTER_OBJS = $(addprefix $(BUILD_DIR)/,$(notdir $(CLUSTER_SRCS:.cpp=.o)))

BRUTE_SRCS = src/apps/brute.cpp src/lib/utils.cpp
BRUTE_OBJS = $(addprefix $(BUILD_DIR)/,$(notdir $(BRUTE_SRCS:.cpp=.o)))

all: $(TARGET) lsh cluster brute

$(TARGET): $(BUILD_DIR) $(APP_OBJS)
	$(CXX) $(CXXFLAGS) $(APP_OBJS) -o $(TARGET)

lsh: $(BUILD_DIR) $(LSH_OBJS)
	$(CXX) $(CXXFLAGS) $(LSH_OBJS) -o lsh

cluster: $(BUILD_DIR) $(CLUSTER_OBJS)
	$(CXX) $(CXXFLAGS) $(CLUSTER_OBJS) -o cluster

brute: $(BUILD_DIR) $(BRUTE_OBJS)
	$(CXX) $(CXXFLAGS) $(BRUTE_OBJS) -o brute

$(BUILD_DIR):
	mkdir -p $(BUILD_DIR)

vpath %.cpp src/apps src/lib

$(BUILD_DIR)/%.o: %.cpp
	$(CXX) $(CXXFLAGS) -c $< -o $@

clean:
	rm -rf $(BUILD_DIR) $(TARGET) lsh cluster brute
