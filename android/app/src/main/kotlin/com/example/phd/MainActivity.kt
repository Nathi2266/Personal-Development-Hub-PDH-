package com.example.phd

import io.flutter.embedding.android.FlutterActivity
import com.google.firebase.Firebase
import com.google.firebase.ai.GenerativeBackend
import com.google.firebase.ai.ai
import android.os.Bundle
import androidx.lifecycle.lifecycleScope
import kotlinx.coroutines.launch

class MainActivity : FlutterActivity() {
    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)

        // Initialize the Gemini Developer API backend service
        // Create a `GenerativeModel` instance with a model that supports your use case
        val model = Firebase.ai(backend = GenerativeBackend.googleAI())
            .generativeModel("gemini-2.5-flash")

        // Provide a prompt that contains text
        val prompt = "Write a story about a magic backpack."

        // To generate text output, call generateContent with the text input
        lifecycleScope.launch {
            val response = model.generateContent(prompt)
            print(response.text)
        }
    }
}
