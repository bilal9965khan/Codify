import express from "express";
import cors from "cors";
import dotenv from "dotenv";
import { GoogleGenerativeAI } from "@google/generative-ai";

dotenv.config();
const app = express();
app.use(cors());
app.use(express.json());

// Initialize server-side client with the API key from environment variables.
// Use an options object to avoid accidentally passing keys in the wrong shape.
const genAI = new GoogleGenerativeAI({ apiKey: process.env.GEMINI_API_KEY });

// Test endpoint to verify API connectivity
app.post("/api/test", async (req, res) => {
  try {
    console.log('Testing Gemini API connection...');
    const model = genAI.getGenerativeModel({ model: "gemini-2.0-flash-exp" });
    const result = await model.generateContent("Respond with 'OK' if you can receive this message.");
    const text = result.response.text();
    res.json({ 
      status: 'success',
      apiKey: process.env.GEMINI_API_KEY ? 'present' : 'missing',
      message: text
    });
  } catch (err) {
    console.error('Test endpoint error:', err);
    res.status(500).json({ 
      status: 'error',
      apiKey: process.env.GEMINI_API_KEY ? 'present' : 'missing',
      error: err.message
    });
  }
});

app.post("/api/review", async (req, res) => {
  try {
    console.log('API Key being used:', process.env.GEMINI_API_KEY);
    const { code, language } = req.body;
    console.log('Request body:', { code, language });
    const model = genAI.getGenerativeModel({ model: "gemini-2.0-flash-exp" });
    console.log('Model initialized successfully');

    console.log('Sending request to Gemini API...');
    const result = await model.generateContent(`
      You are an expert developer. Review this ${language} code in detail:
      ${code}
    `);
    console.log('Received response from Gemini API');

    const text = result.response.text();
    res.json({ review: text });
  } catch (err) {
    console.error(err);
    res.status(500).json({ error: "Something went wrong while reviewing code" });
  }
});

app.listen(5000, () => console.log("✅ Server running on port 5000"));
