package com.example.leakyapp

import android.os.Bundle
import android.os.Trace
import android.widget.Button
import android.widget.Toast
import androidx.activity.enableEdgeToEdge
import androidx.appcompat.app.AppCompatActivity
import androidx.core.view.ViewCompat
import androidx.core.view.WindowInsetsCompat

class MainActivity : AppCompatActivity() {
    companion object {
        // Load native library
        init {
            System.loadLibrary("leakyapp")
        }
    }

    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        enableEdgeToEdge()
        setContentView(R.layout.activity_main)

        // Trigger this multiple times to see leak grow
        findViewById<Button>(R.id.allocateButton).setOnClickListener {
            Trace.beginSection("setOnClickListener")
            try {
                // Create native memory leak
                leakNativeMemory()

                Toast.makeText(
                        this,
                        "Leaked native memory",
                        Toast.LENGTH_SHORT
                    )
                    .show()
            } finally {
                Trace.endSection()
            }
        }

        ViewCompat.setOnApplyWindowInsetsListener(findViewById(R.id.main)) { v, insets ->
            val systemBars = insets.getInsets(WindowInsetsCompat.Type.systemBars())
            v.setPadding(systemBars.left, systemBars.top, systemBars.right, systemBars.bottom)
            insets
        }
    }

    // Native method declarations
    external fun leakNativeMemory()
    external fun clearNativeLeak()
}
