# 🎙️ Local AI Sales Assistant (Voice-to-Automation)

An end-to-end, low-latency voice assistant designed for professional sales environments. This system integrates high-end audio hardware (**Focusrite Scarlett**) with a locally hosted AI stack to provide real-time product consultations, price lookups, and automated CRM logging via **n8n**.

[Image of a technical architecture diagram showing Microphone -> Whisper STT -> Llama 3.2 -> Kokoro TTS -> Speaker and Transcript -> n8n]

## 🚀 Overview

This project bypasses the cloud to ensure data privacy and zero subscription costs. It uses **Pipecat** to orchestrate a complex pipeline of specialized AI models, all running in a coordinated Docker environment optimized for NVIDIA GPUs.

### **Key Features**
* **Hardware-Accelerated Voice:** Direct integration with ASIO/Focusrite audio drivers via Docker and PortAudio.
* **Local AI Stack:** * **Brain:** Llama 3.2 (via Ollama) for reasoning and sales persona.
    * **Ears:** Faster-Whisper (via Speaches) for near-instant speech-to-text.
    * **Mouth:** Kokoro TTS for high-quality, human-like voice synthesis.
* **Automated CRM Logging:** Full transcripts are automatically batched and sent to an **n8n** workflow for lead analysis and follow-up.
* **German Market Ready:** Configured for German language support and local DSGVO (GDPR) compliance.

---

## 🏗️ System Architecture

The system is built using a **microservices architecture** managed by Docker Compose:

| Service | Technology | Role |
| :--- | :--- | :--- |
| **Assistant** | Python (Pipecat) | Pipeline Orchestrator & Logic |
| **LLM** | Ollama (Llama 3.2) | Sales Persona & Product Knowledge |
| **STT** | Speaches (Whisper) | Real-time Transcription |
| **TTS** | Kokoro | Text-to-Speech Synthesis |
| **Automation** | n8n | CRM Integration & Post-Call Workflow |
| **Database** | PGVector | Long-term Memory & Task Storage |

---

## ⚙️ Hardware Optimization (GTX 1080 Ti)

To ensure smooth operation on consumer-grade hardware, several optimizations were implemented:
* **VRAM Management:** Utilized `OLLAMA_KEEP_ALIVE=5m` to ensure the GPU is freed for other tasks after inactivity.
* **Flash Attention:** Enabled `OLLAMA_FLASH_ATTENTION=1` for a significant speed boost on the Pascal architecture.
* **Quantization:** Used `int8` compute types for Whisper and 4-bit quantization for Llama to maximize inference speed without sacrificing sales accuracy.

---

## 🛠️ Installation & Setup

### **Prerequisites**
* **Docker Desktop** with NVIDIA Container Toolkit.
* **Secrets:** A `./secrets/db_password.txt` file for the Postgres

### **Quick Start**
1. **Clone the Repository:**
   '''bash
   git clone [https://github.com/your-username/ai-sales-assistant.git](https://github.com/FCJFB/ai-sales-assistant.git)
   cd ai-sales-assistant'''
2. Launch the AI stack
	'''bash
	docker-compose up -d
	'''

3. Run the assistant
	'''
	pip install -r requirements.txt
	python push_to_talk.py
	'''
##🤖 The Sales Workflow

The assistant is programmed with a strict sales persona to prevent "hallucinations":

    Fact-Grounded: Only recommends products from the internal catalog.

    Anti-Haggling: Maintains fixed pricing logic through system prompt constraints.

    n8n Loop: On call-end, the N8NBatchLogger sends the full transcript to an n8n Webhook for automated lead scoring and CRM updates.

##🐳 Docker Multi-Stage Build

This project utilizes a multi-stage Dockerfile to minimize the production footprint. By separating the build environment (compiling audio drivers) from the runtime environment (slim Debian), the final assistant image is optimized for deployment.
---

## 🇪🇺 Privacy & EU Regulation Compliance (GDPR/DSGVO)

This project is designed with a **Privacy-First** architecture, making it ideal for European business environments:

* **Local Inference:** All voice processing (STT), reasoning (LLM), and synthesis (TTS) occur on-premise. No voice data or transcripts are transmitted to third-party AI providers (OpenAI, Microsoft, etc.).
* **Data Sovereignty:** By hosting the n8n automation engine and Postgres database within the same local Docker network, the business retains full ownership of all customer interaction data.
* **PII Masking:** The modular Python pipeline allows for the implementation of PII (Personally Identifiable Information) scrubbing before transcripts are saved to long-term storage.
* **DSGVO Conformity:** This architecture significantly simplifies the required Record of Processing Activities (VVT) and Data Protection Impact Assessments (DSFA) compared to cloud-based alternatives.

---

## 📝 License
Distributed under the MIT License. See `LICENSE` for more information.