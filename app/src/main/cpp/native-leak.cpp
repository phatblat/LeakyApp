#include <jni.h>
#include <cstdlib>
#include <cstring>
#include <time.h>
#include <android/trace.h>

// Global pointer to leaked memory - this will cause native memory leak
static char* leaked_memory = nullptr;
static size_t allocation_size = 0;

extern "C" {
    JNIEXPORT void JNICALL
    Java_com_example_leakyapp_MainActivity_leakNativeMemory(JNIEnv *env, jobject thiz) {
        ATrace_beginSection("Java_com_example_leakyapp_MainActivity_leakNativeMemory");

        // Allocate 10MB of native memory (this will leak)
        allocation_size = 10 * 1024 * 1024; // 10MB

        // Allocate and fill with data to make it actually use memory
        leaked_memory = (char*)malloc(allocation_size);

        if (leaked_memory != nullptr) {
            // Fill with some data to make it actually use memory
            memset(leaked_memory, 0x42, allocation_size);
        }

        // Add a 0.25 second delay before returning
        // This gives the system time to process the allocation
        struct timespec ts;
        ts.tv_sec = 0;
        ts.tv_nsec = 250000000; // 250 milliseconds = 0.25 seconds
        nanosleep(&ts, NULL);

        // Note: We don't free this memory to create the leak
        // This simulates a native memory leak that will grow over time
        ATrace_endSection();
    }

    JNIEXPORT void JNICALL
    Java_com_example_leakyapp_MainActivity_clearNativeLeak(JNIEnv *env, jobject thiz) {
        // Free the leaked memory if it exists
        if (leaked_memory != nullptr) {
            free(leaked_memory);
            leaked_memory = nullptr;
            allocation_size = 0;
        }
    }
}
