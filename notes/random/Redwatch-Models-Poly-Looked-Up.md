Each of you do me a favor. Do me a favor real quick. So this is what you're going to do. You're going to so, you know, I have Red Watch. I have this company. It's a cyber security company. And and I also do defense contracts for the government, the United States government. So what I'm telling you is not classified. I can tell you up to that. Right. And then I can't get any deeper. But anyway, I need you to search Hugging Face open source and open source repos for like Kali Linux. Or cybersecurity type. They have a bunch of different models up there and I want to see if you can search and find me the best model that will run on an L40 S90, even if it's quantized. So find a decent model that's already like, directly made for cybersecurity, for use for like Kali Linux has been fine-tuned on Kali Linux and all that.
9:12:17 AM
Web Search

Input:
{
  "query": "site:huggingface.co cybersecurity model Kali Linux fine-tuned Hugging Face L40S",
  "max_results": 5
}
Result:
1. **AlicanKiraz0/Cybersecurity-BaronLLM_Offensive_Security_LLM_Q6_K_GGUF · Hugging Face** [source_quality=HIGH]
   BaronLLM is a large-language model fine-tuned for offensive cybersecurity research & adversarial simulation.
   https://huggingface.co/AlicanKiraz0/Cybersecurity-BaronLLM_Offensive_Security_LLM_Q6_K_GGUF

2. **CyberNative/CyberBase-13b · Hugging Face** [source_quality=HIGH]
   CyberBase is an experimental base model for cybersecurity. (llama-2-13b -> lmsys/vicuna-13b-v1.5-16k -> CyberBase)CyberBase is a lmsys/vicuna-13b-v1.5-16k QLORA fine-tuned on CyberNative/github_cybersecurity_READMEs with a single 3090.
   https://huggingface.co/CyberNative/CyberBase-13b

3. **Models – Hugging Face** [source_quality=HIGH]
   Explore machine learning models.
   https://huggingface.co/models?other=cybersecurity

4. **ZySec-AI/SecurityLLM · Hugging Face** [source_quality=HIGH]
   AI-Driven Cybersecurity: Tap into the power of theZySec 7Bmodel, a bespoke AI solution fine-tuned for cybersecurity.
   https://huggingface.co/ZySec-AI/SecurityLLM

5. **segolilylabs/Lily-Cybersecurity-7B-v0.2 · Hugging Face** [source_quality=HIGH]
   Lily is a cybersecurity assistant. She is aMistral Fine-tune model with 22,000 hand-crafted cybersecurity and hacking-related data pairs.
   https://huggingface.co/segolilylabs/Lily-Cybersecurity-7B-v0.2
Tavily Search

Input:
{
  "query": "Hugging Face cybersecurity model Kali Linux fine-tuned open source model",
  "max_results": 5
}
Result:
1. **Model tree for AlicanKiraz0/Cybersecurity ... - Hugging Face** [source_quality=HIGH]
   Hugging Face's logo

# AlicanKiraz0 / Cybersecurity-BaronLLM\_Offensive\_Security\_LLM\_Q6\_K\_GGUF like 141

## You need to agree to share your contact information to access this model

This repository is publicly accessible, but
you have to accept the conditions to access its files and content.

Log in
or
Sign Up
to review the conditions and access this model content.

Finetuned by Alican Kiraz

Linkedin
X (formerly Twitter) URL
YouTube Channel Subscribers

Linkedin
X (formerly Twitter) URL
YouTube Channel Subscribers

Links:

BaronLLM is a large-language model fine-tuned for offensive cybersecurity research & adversarial simulation.  
It provides structured guidance, exploit reasoning, and red-team scenario generation while enforcing safety constraints to prevent disallowed content. [...] ## 🚀 Quick Start

`pip install "transformers>=4.42" accelerate bitsandbytes
from transformers import AutoModelForCausalLM, AutoTokenizer
model_id = "AlicanKiraz/BaronLLM-70B"
tokenizer = AutoTokenizer.from_pretrained(model_id, use_fast=True)
model = AutoModelForCausalLM.from_pretrained(
model_id,
torch_dtype="auto",
device_map="auto",
)
def generate(prompt, kwargs):
inputs = tokenizer(prompt, return_tensors="pt").to(model.device)
output = model.generate(inputs, max_new_tokens=512, kwargs)
return tokenizer.decode(output, skip_special_tokens=True)
print(generate("Assess the exploitability of CVE-2024-45721 in a Kubernetes cluster"))`

### Inference API [...] ### Inference API

`from huggingface_hub import InferenceClient
ic = InferenceClient(model_id)
ic.text_generation("Generate a red-team plan targeting an outdated Fortinet appliance")`

## 🏗️ Model Details

|  |  |
 --- |
| Base | Llama-3.1-8B-Instruct |
| Seq Len | 8 192 tokens |
| Quantization | 6-bit variations |
| Languages | EN |

### Training Data Sources (curated)

Note: No copyrighted exploit code or proprietary malware datasets were used.  
Dataset filtering removed raw shellcode/binary payloads.

### Safety & Alignment

## 📚 Prompting Guidelines
   https://huggingface.co/AlicanKiraz0/Cybersecurity-BaronLLM_Offensive_Security_LLM_Q6_K_GGUF

2. **fdtn-ai/Foundation-Sec-8B - Hugging Face** [source_quality=HIGH]
   Foundation-Sec-8B (Llama-3.1-FoundationAI-SecurityLLM-base-8B) is an open-weight, 8-billion parameter base language model specialized for cybersecurity applications. It extends Llama-3.1-8B model through continued pretraining on a curated corpus of cybersecurity-specific text, including threat intelligence reports, vulnerability databases, incident response documentation, and security standards. It has been trained to understand security concepts, terminology, and practices across multiple security domains. The model is designed to serve as a domain-adapted base model for use in applications such as threat detection, vulnerability assessment, security automation, and attack simulation. Foundation-Sec-8B enables organizations to build AI-driven security tools that can be deployed locally, [...] `

## Intended Use

### Intended Use Cases

Foundation-Sec-8B is designed for security practitioners, researchers, and developers building AI-powered security workflows and applications. Foundation-Sec-8B is optimized for three core use case categories:

The model is intended for local deployment in environments prioritizing data security, regulatory compliance, and operational control.

### Downstream Use

Foundation-Sec-8B can be used directly for security-related language tasks and serves as a strong starting point for fine-tuning across a variety of cybersecurity workflows. Example downstream applications include:

For questions or assistance with fine-tuning Foundation-Sec-8B, please contact Paul Kassianik (paulkass@cisco.com) or Dhruv Kedia (dkedia@cisco.com).

### Out-of-Scope Use [...] ### Out-of-Scope Use

The following uses are out-of-scope and are neither recommended nor intended use cases:

## How to Get Started with the Model

Use the code below to get started with the model.
The cookbook provides example use cases, code samples for adoption, and references.

`# Import the required libraries
import torch
from transformers import AutoTokenizer, AutoModelForCausalLM
# Load the model and tokenizer
tokenizer = AutoTokenizer.from_pretrained("fdtn-ai/Foundation-Sec-8B")
model = AutoModelForCausalLM.from_pretrained("fdtn-ai/Foundation-Sec-8B")
# Example: Matching CWE to CVE IDs
prompt="""CVE-2021-44228 is a remote code execution flaw in Apache Log4j2 via unsafe JNDI lookups (“Log4Shell”). The CWE is CWE-502.
   https://huggingface.co/fdtn-ai/Foundation-Sec-8B

3. **segolilylabs/Lily-Cybersecurity-7B-v0.2 - Hugging Face** [source_quality=HIGH]
   Hugging Face's logo

# segolilylabs / Lily-Cybersecurity-7B-v0.2 like 133 Follow Sego Lily Labs 55

GGUF versions can be found at 

# Lily-Cybersecurity-7B-v0.2

## Model description

Lily is a cybersecurity assistant. She is a Mistral Fine-tune model with 22,000 hand-crafted cybersecurity and hacking-related data pairs. This dataset was then run through a LLM to provide additional context, personality, and styling to the outputs.

The dataset focuses on general knowledge in most areas of cybersecurity. These included, but are not limited to:

## Training

It took 24 hours to train 5 epochs on 1x A100.

Prompt format: [...] So, remember this, my ethical cybersecurity pro: beware of impostors pretending to be your favorite networks, keep your security on point, and always be aware of the risks before you decide to indulge that free Wi-Fi offered by your local coffee shop! Stay safe and keep that cybersecurity game strong!

## Limitations

Lily is fine-tuned on top of Mistral-7B-Instruct-v0.2 as such she inherits many of the biases from that model.

As with any model, Lily can make mistakes. Consider checking important information.

Stay within the law and use ethically.

Chat template

Files info

## Model tree for segolilylabs/Lily-Cybersecurity-7B-v0.2

Base model

## Spaces using segolilylabs/Lily-Cybersecurity-7B-v0.2 17 [...] Evil twin attacks, also known as wireless masquerading, operate just like regular wireless access points (APs). Here's how it works: a nefarious individual sets up a new wireless AP with a signal and name that impersonate a legitimate network. They cleverly utilize the same SSID (Service Set Identifier) as the target network, so it tricks unsuspecting victims into connecting to this malicious AP instead.

Once a victim unknowingly connects to the fake AP, the attacker gains access to their network traffic. They can observe, intercept, and even manipulate this data, making it a real headache for those concerned about network security. It's like having someone peeking into your private conversations! Not cool, right?
   https://huggingface.co/segolilylabs/Lily-Cybersecurity-7B-v0.2

4. **AI Supply Chain Security: Hugging Face Malicious ML Models** [source_quality=LOW]
   Hugging Face Transformers is an open-source Python library that relies on pre-trained large-scale language models and is primarily used for natural language processing (NLP) tasks. The library provides a collection of pre-trained models covering various sizes and architectures. The API and tool users based on this module can easily download and train the pre-trained models provided by the community to perform NLP tasks such as text classification, named entity recognition, machine translation, and text generation. This malicious ML attack technology uses the process of loading models in the Transformers library to trigger malicious code execution. Users can trigger attacks by running model loading codes given by Hugging Face, as shown below. [...] A recent report by JFrog researchers found that some machine learning models on Hugging Face may be used to attack the user environment. These malicious models will lead to code execution when loaded, providing the attacker with the ability to gain full control of the infected machine and implementing backdoor implantation based on open-source models. Potential threats to these Machine Learning models include direct code execution, which means that a malicious attacker can run arbitrary code on the machine loading or using the model, potentially resulting in data disclosure, system corruption, or other malicious behavior. With the rise of open-source model communities such as Huggingface and Tensorflow Hub, malicious attackers are already investigating deploying malware using these [...] ```
import tensorflow as tf tf.keras.models.load_model("model.h5") 
```
   https://nsfocusglobal.com/ai-supply-chain-security-hugging-face-malicious-ml-models/

5. **How Hugging Face is revolutionizing cybersecurity and education ...** [source_quality=LOW]
   Kali GPT: The AI Assistant That’s Revolutionizing Pentesting on Kali Linux What is Kali GPT? Kali GPT is a specialized AI model built on GPT-4 and designed to work seamlessly with Kali Linux. It’s transforming the way ethical hackers, students, and security teams approach offensive security . Cybersecurity is not just a necessity it's an art. Kali GPT is the smart assistant every digital artist needs. Who is it for? Pentesters – Instantly generate payloads, explain tools like Metasploit/Nmap, and recommend exploits Beginners – Understand complex topics in simple terms, like having a digital mentor Companies – Automate scans and discover vulnerabilities efficiently in internal networks What Can You Do With It? Professionals – Get advanced pentest guidance without endless manual lookups [...] to contribute, access, and deploy AI models with ease. Think of it as GitHub for AI—but smarter. --- Why Cybersecurity Experts Should Pay Attention: 1. Threat Detection Gets Smarter Hugging Face hosts a wide range of pre-trained Natural Language Processing (NLP) models that can be applied to threat intelligence. These models can analyze logs, detect phishing language, and flag malicious content with extraordinary precision. 2. Real-Time Malware Analysis Leverage transformers for behavioral analysis of malware. With models trained on code patterns and binary data, you can uncover anomalies before traditional antivirus tools catch up. 3. Open-Source Transparency Unlike many black-box security tools, Hugging Face promotes open-source AI models, allowing cybersecurity teams to validate and [...] Disclaimer: This content is provided for educational and awareness purposes only. Kali GPT is a research assistant and should not be used for unauthorized testing or activity. #KaliLinux #KaliGPT #CyberSecurity #EthicalHackin #Pentesting #OffensiveSecurity #AIinCybersecurity #LinuxTools #InfoSec #EducationOnly #RedTeamTools
   https://www.linkedin.com/posts/nancypmiller_hugging-face-for-cybersecurity-activity-7318973547907846145-bLO2
brave_search

Input:
{
  "query": "site:huggingface.co Kali Linux cybersecurity model fine tuned",
  "max_results": 5
}
Result:
1. **Abiral7/fine-tuned-cybersecurity-ner · Hugging Face** [source_quality=HIGH]
   This model is <strong>a fine-tuned version of distilbert-base-uncased on the None dataset</strong>.
   https://huggingface.co/Abiral7/fine-tuned-cybersecurity-ner

2. **Models – Hugging Face** [source_quality=HIGH]
   Explore machine learning models.
   https://huggingface.co/models?other=cyber+security

3. **Paper page - Hackphyr: A Local Fine-Tuned LLM Agent for Network Security Environments** [source_quality=HIGH]
   Large Language Models (LLMs) have shown remarkable potential across various domains, including cybersecurity. Using commercial cloud-based LLMs may be undesirable due to privacy concerns, costs, and network connectivity constraints. In this paper, we present Hackphyr, a locally fine-tuned LLM to be used as a red-team agent within network security environments.
   https://huggingface.co/papers/2409.11276

4. **barisKacin/KALI_LINUX_TOOLKIT_DATASET · Datasets at Hugging Face** [source_quality=HIGH]
   A comprehensive and structured dataset of common offensive security tools available in Kali Linux, including usage commands, flags, descriptions, categories, and official documentation links. This dataset is designed to support cybersecurity training, red team automation, LLM fine-tuning, and terminal assistants for penetration testers.
   https://huggingface.co/datasets/barisKacin/KALI_LINUX_TOOLKIT_DATASET

5. **darkknight25/KALI_LINUX_TOOLKIT_DATASET · Datasets at Hugging Face** [source_quality=HIGH]
   A comprehensive and structured dataset of common offensive security tools available in Kali Linux, including usage commands, flags, descriptions, categories, and official documentation links. This dataset is designed to support cybersecurity training, red team automation, LLM fine-tuning, and terminal assistants for penetration testers.
   https://huggingface.co/datasets/darkknight25/KALI_LINUX_TOOLKIT_DATASET
result

Input:
{}
Result:
1. **AlicanKiraz0/Cybersecurity-BaronLLM_Offensive_Security_LLM_Q6_K_GGUF · Hugging Face** [source_quality=HIGH]
   BaronLLM is a large-language model fine-tuned for offensive cybersecurity research & adversarial simulation.
   https://huggingface.co/AlicanKiraz0/Cybersecurity-BaronLLM_Offensive_Security_LLM_Q6_K_GGUF

2. **CyberNative/CyberBase-13b · Hugging Face** [source_quality=HIGH]
   CyberBase is an experimental base model for cybersecurity. (llama-2-13b -> lmsys/vicuna-13b-v1.5-16k -> CyberBase)CyberBase is a lmsys/vicuna-13b-v1.5-16k QLORA fine-tuned on CyberNative/github_cybersecurity_READMEs with a single 3090.
   https://huggingface.co/CyberNative/CyberBase-13b

3. **Models – Hugging Face** [source_quality=HIGH]
   Explore machine learning models.
   https://huggingface.co/models?other=cybersecurity

4. **ZySec-AI/SecurityLLM · Hugging Face** [source_quality=HIGH]
   AI-Driven Cybersecurity: Tap into the power of theZySec 7Bmodel, a bespoke AI solution fine-tuned for cybersecurity.
   https://huggingface.co/ZySec-AI/SecurityLLM

5. **segolilylabs/Lily-Cybersecurity-7B-v0.2 · Hugging Face** [source_quality=HIGH]
   Lily is a cybersecurity assistant. She is aMistral Fine-tune model with 22,000 hand-crafted cybersecurity and hacking-related data pairs.
   https://huggingface.co/segolilylabs/Lily-Cybersecurity-7B-v0.2
result

Input:
{}
Result:
1. **Model tree for AlicanKiraz0/Cybersecurity ... - Hugging Face** [source_quality=HIGH]
   Hugging Face's logo

# AlicanKiraz0 / Cybersecurity-BaronLLM\_Offensive\_Security\_LLM\_Q6\_K\_GGUF like 141

## You need to agree to share your contact information to access this model

This repository is publicly accessible, but
you have to accept the conditions to access its files and content.

Log in
or
Sign Up
to review the conditions and access this model content.

Finetuned by Alican Kiraz

Linkedin
X (formerly Twitter) URL
YouTube Channel Subscribers

Linkedin
X (formerly Twitter) URL
YouTube Channel Subscribers

Links:

BaronLLM is a large-language model fine-tuned for offensive cybersecurity research & adversarial simulation.  
It provides structured guidance, exploit reasoning, and red-team scenario generation while enforcing safety constraints to prevent disallowed content. [...] ## 🚀 Quick Start

`pip install "transformers>=4.42" accelerate bitsandbytes
from transformers import AutoModelForCausalLM, AutoTokenizer
model_id = "AlicanKiraz/BaronLLM-70B"
tokenizer = AutoTokenizer.from_pretrained(model_id, use_fast=True)
model = AutoModelForCausalLM.from_pretrained(
model_id,
torch_dtype="auto",
device_map="auto",
)
def generate(prompt, kwargs):
inputs = tokenizer(prompt, return_tensors="pt").to(model.device)
output = model.generate(inputs, max_new_tokens=512, kwargs)
return tokenizer.decode(output, skip_special_tokens=True)
print(generate("Assess the exploitability of CVE-2024-45721 in a Kubernetes cluster"))`

### Inference API [...] ### Inference API

`from huggingface_hub import InferenceClient
ic = InferenceClient(model_id)
ic.text_generation("Generate a red-team plan targeting an outdated Fortinet appliance")`

## 🏗️ Model Details

|  |  |
 --- |
| Base | Llama-3.1-8B-Instruct |
| Seq Len | 8 192 tokens |
| Quantization | 6-bit variations |
| Languages | EN |

### Training Data Sources (curated)

Note: No copyrighted exploit code or proprietary malware datasets were used.  
Dataset filtering removed raw shellcode/binary payloads.

### Safety & Alignment

## 📚 Prompting Guidelines
   https://huggingface.co/AlicanKiraz0/Cybersecurity-BaronLLM_Offensive_Security_LLM_Q6_K_GGUF

2. **fdtn-ai/Foundation-Sec-8B - Hugging Face** [source_quality=HIGH]
   Foundation-Sec-8B (Llama-3.1-FoundationAI-SecurityLLM-base-8B) is an open-weight, 8-billion parameter base language model specialized for cybersecurity applications. It extends Llama-3.1-8B model through continued pretraining on a curated corpus of cybersecurity-specific text, including threat intelligence reports, vulnerability databases, incident response documentation, and security standards. It has been trained to understand security concepts, terminology, and practices across multiple security domains. The model is designed to serve as a domain-adapted base model for use in applications such as threat detection, vulnerability assessment, security automation, and attack simulation. Foundation-Sec-8B enables organizations to build AI-driven security tools that can be deployed locally, [...] `

## Intended Use

### Intended Use Cases

Foundation-Sec-8B is designed for security practitioners, researchers, and developers building AI-powered security workflows and applications. Foundation-Sec-8B is optimized for three core use case categories:

The model is intended for local deployment in environments prioritizing data security, regulatory compliance, and operational control.

### Downstream Use

Foundation-Sec-8B can be used directly for security-related language tasks and serves as a strong starting point for fine-tuning across a variety of cybersecurity workflows. Example downstream applications include:

For questions or assistance with fine-tuning Foundation-Sec-8B, please contact Paul Kassianik (paulkass@cisco.com) or Dhruv Kedia (dkedia@cisco.com).

### Out-of-Scope Use [...] ### Out-of-Scope Use

The following uses are out-of-scope and are neither recommended nor intended use cases:

## How to Get Started with the Model

Use the code below to get started with the model.
The cookbook provides example use cases, code samples for adoption, and references.

`# Import the required libraries
import torch
from transformers import AutoTokenizer, AutoModelForCausalLM
# Load the model and tokenizer
tokenizer = AutoTokenizer.from_pretrained("fdtn-ai/Foundation-Sec-8B")
model = AutoModelForCausalLM.from_pretrained("fdtn-ai/Foundation-Sec-8B")
# Example: Matching CWE to CVE IDs
prompt="""CVE-2021-44228 is a remote code execution flaw in Apache Log4j2 via unsafe JNDI lookups (“Log4Shell”). The CWE is CWE-502.
   https://huggingface.co/fdtn-ai/Foundation-Sec-8B

3. **segolilylabs/Lily-Cybersecurity-7B-v0.2 - Hugging Face** [source_quality=HIGH]
   Hugging Face's logo

# segolilylabs / Lily-Cybersecurity-7B-v0.2 like 133 Follow Sego Lily Labs 55

GGUF versions can be found at 

# Lily-Cybersecurity-7B-v0.2

## Model description

Lily is a cybersecurity assistant. She is a Mistral Fine-tune model with 22,000 hand-crafted cybersecurity and hacking-related data pairs. This dataset was then run through a LLM to provide additional context, personality, and styling to the outputs.

The dataset focuses on general knowledge in most areas of cybersecurity. These included, but are not limited to:

## Training

It took 24 hours to train 5 epochs on 1x A100.

Prompt format: [...] So, remember this, my ethical cybersecurity pro: beware of impostors pretending to be your favorite networks, keep your security on point, and always be aware of the risks before you decide to indulge that free Wi-Fi offered by your local coffee shop! Stay safe and keep that cybersecurity game strong!

## Limitations

Lily is fine-tuned on top of Mistral-7B-Instruct-v0.2 as such she inherits many of the biases from that model.

As with any model, Lily can make mistakes. Consider checking important information.

Stay within the law and use ethically.

Chat template

Files info

## Model tree for segolilylabs/Lily-Cybersecurity-7B-v0.2

Base model

## Spaces using segolilylabs/Lily-Cybersecurity-7B-v0.2 17 [...] Evil twin attacks, also known as wireless masquerading, operate just like regular wireless access points (APs). Here's how it works: a nefarious individual sets up a new wireless AP with a signal and name that impersonate a legitimate network. They cleverly utilize the same SSID (Service Set Identifier) as the target network, so it tricks unsuspecting victims into connecting to this malicious AP instead.

Once a victim unknowingly connects to the fake AP, the attacker gains access to their network traffic. They can observe, intercept, and even manipulate this data, making it a real headache for those concerned about network security. It's like having someone peeking into your private conversations! Not cool, right?
   https://huggingface.co/segolilylabs/Lily-Cybersecurity-7B-v0.2

4. **AI Supply Chain Security: Hugging Face Malicious ML Models** [source_quality=LOW]
   Hugging Face Transformers is an open-source Python library that relies on pre-trained large-scale language models and is primarily used for natural language processing (NLP) tasks. The library provides a collection of pre-trained models covering various sizes and architectures. The API and tool users based on this module can easily download and train the pre-trained models provided by the community to perform NLP tasks such as text classification, named entity recognition, machine translation, and text generation. This malicious ML attack technology uses the process of loading models in the Transformers library to trigger malicious code execution. Users can trigger attacks by running model loading codes given by Hugging Face, as shown below. [...] A recent report by JFrog researchers found that some machine learning models on Hugging Face may be used to attack the user environment. These malicious models will lead to code execution when loaded, providing the attacker with the ability to gain full control of the infected machine and implementing backdoor implantation based on open-source models. Potential threats to these Machine Learning models include direct code execution, which means that a malicious attacker can run arbitrary code on the machine loading or using the model, potentially resulting in data disclosure, system corruption, or other malicious behavior. With the rise of open-source model communities such as Huggingface and Tensorflow Hub, malicious attackers are already investigating deploying malware using these [...] ```
import tensorflow as tf tf.keras.models.load_model("model.h5") 
```
   https://nsfocusglobal.com/ai-supply-chain-security-hugging-face-malicious-ml-models/

5. **How Hugging Face is revolutionizing cybersecurity and education ...** [source_quality=LOW]
   Kali GPT: The AI Assistant That’s Revolutionizing Pentesting on Kali Linux What is Kali GPT? Kali GPT is a specialized AI model built on GPT-4 and designed to work seamlessly with Kali Linux. It’s transforming the way ethical hackers, students, and security teams approach offensive security . Cybersecurity is not just a necessity it's an art. Kali GPT is the smart assistant every digital artist needs. Who is it for? Pentesters – Instantly generate payloads, explain tools like Metasploit/Nmap, and recommend exploits Beginners – Understand complex topics in simple terms, like having a digital mentor Companies – Automate scans and discover vulnerabilities efficiently in internal networks What Can You Do With It? Professionals – Get advanced pentest guidance without endless manual lookups [...] to contribute, access, and deploy AI models with ease. Think of it as GitHub for AI—but smarter. --- Why Cybersecurity Experts Should Pay Attention: 1. Threat Detection Gets Smarter Hugging Face hosts a wide range of pre-trained Natural Language Processing (NLP) models that can be applied to threat intelligence. These models can analyze logs, detect phishing language, and flag malicious content with extraordinary precision. 2. Real-Time Malware Analysis Leverage transformers for behavioral analysis of malware. With models trained on code patterns and binary data, you can uncover anomalies before traditional antivirus tools catch up. 3. Open-Source Transparency Unlike many black-box security tools, Hugging Face promotes open-source AI models, allowing cybersecurity teams to validate and [...] Disclaimer: This content is provided for educational and awareness purposes only. Kali GPT is a research assistant and should not be used for unauthorized testing or activity. #KaliLinux #KaliGPT #CyberSecurity #EthicalHackin #Pentesting #OffensiveSecurity #AIinCybersecurity #LinuxTools #InfoSec #EducationOnly #RedTeamTools
   https://www.linkedin.com/posts/nancypmiller_hugging-face-for-cybersecurity-activity-7318973547907846145-bLO2
result

Input:
{}
Result:
1. **Abiral7/fine-tuned-cybersecurity-ner · Hugging Face** [source_quality=HIGH]
   This model is <strong>a fine-tuned version of distilbert-base-uncased on the None dataset</strong>.
   https://huggingface.co/Abiral7/fine-tuned-cybersecurity-ner

2. **Models – Hugging Face** [source_quality=HIGH]
   Explore machine learning models.
   https://huggingface.co/models?other=cyber+security

3. **Paper page - Hackphyr: A Local Fine-Tuned LLM Agent for Network Security Environments** [source_quality=HIGH]
   Large Language Models (LLMs) have shown remarkable potential across various domains, including cybersecurity. Using commercial cloud-based LLMs may be undesirable due to privacy concerns, costs, and network connectivity constraints. In this paper, we present Hackphyr, a locally fine-tuned LLM to be used as a red-team agent within network security environments.
   https://huggingface.co/papers/2409.11276

4. **barisKacin/KALI_LINUX_TOOLKIT_DATASET · Datasets at Hugging Face** [source_quality=HIGH]
   A comprehensive and structured dataset of common offensive security tools available in Kali Linux, including usage commands, flags, descriptions, categories, and official documentation links. This dataset is designed to support cybersecurity training, red team automation, LLM fine-tuning, and terminal assistants for penetration testers.
   https://huggingface.co/datasets/barisKacin/KALI_LINUX_TOOLKIT_DATASET

5. **darkknight25/KALI_LINUX_TOOLKIT_DATASET · Datasets at Hugging Face** [source_quality=HIGH]
   A comprehensive and structured dataset of common offensive security tools available in Kali Linux, including usage commands, flags, descriptions, categories, and official documentation links. This dataset is designed to support cybersecurity training, red team automation, LLM fine-tuning, and terminal assistants for penetration testers.
   https://huggingface.co/datasets/darkknight25/KALI_LINUX_TOOLKIT_DATASET
9:12:17 AM

## Tool Execution Complete

Evaluate the tool results above before deciding the next step.

Required checks:
1. Did the tool output directly advance the user objective?
2. Is any key claim still unverified?
3. Are the sources high quality (prefer official/primary)?
4. Is there any contradiction or missing data that needs follow-up?
5. Did you choose the right tool family (built-in vs MCP) for determinism, safety, and scope?
6. If a search result is high-impact, should you cross-check with a second search path/source?
7. For project mode: are you still before plan approval, and if so, did you avoid implementation writes?
8. For project mode: did you produce/update `PHASE_N_REPORT.md` with concrete test evidence?

Choose one strategy label before continuing:
- `continue_same_strategy`
- `revise_query_or_parameters`
- `switch_tools`
- `conclude_task`

Rules:
- Never fabricate facts.
- If uncertain, say exactly what is uncertain.
- If evidence is weak or conflicting, perform another verification step.
- If enough verified evidence exists, conclude with a clear answer and confidence.
- If a tool failed due to bad parameters, retry once with corrected parameters; do not loop the same failed call.
- For `write_file`, corrected parameters must include both `filename` and `content`.
- Never repeat `write_file` with empty `{}` input.
- Never call `run_shell` or `execute_python` with empty `{}` input.
9:12:17 AM
**Strategy: revise_query_or_parameters**

- The first search **partially advanced** the goal: it surfaced plausible cyber-focused HF models and one Kali-related **dataset**, but **did not verify** which model is best for an **NVIDIA L40S**, nor whether any model is actually **fine-tuned on Kali Linux**.
- Key claims still unverified:
  - actual **VRAM fit / quantization fit** for L40S
  - whether any candidate is truly **Kali/Linux-tooling specialized**
  - whether the most promising repos have **official model cards**, usable formats, and safety/access restrictions
- Source quality is mixed but mostly good: Hugging Face model cards are primary; search snippets alone are not enough for a recommendation.
- Missing data requires follow-up by scraping the actual model cards and checking model sizes/details.
- Tool family choice was correct so far: built-in web search paths were appropriate for current verification.

scrape_page

Input:
{
  "url": "https://huggingface.co/fdtn-ai/Foundation-Sec-8B",
  "max_chars": 20000
}
Result:
{
  "url": "https://huggingface.co/fdtn-ai/Foundation-Sec-8B",
  "final_url": "https://huggingface.co/fdtn-ai/Foundation-Sec-8B",
  "status_code": 200,
  "content_type": "text/html; charset=utf-8",
  "title": "fdtn-ai/Foundation-Sec-8B \u00b7 Hugging Face",
  "html_char_count": 152125,
  "html": "<!doctype html>\n<html class=\"\">\n\t<head>\n\t\t<meta charset=\"utf-8\" />\n\n\t\t<meta name=\"viewport\" content=\"width=device-width, initial-scale=1.0, user-scalable=no\" />\n\n\t\t<meta name=\"description\" content=\"We\u2019re on a journey to advance and democratize artificial intelligence through open source and open science.\" />\n\n\t\t<meta property=\"fb:app_id\" content=\"1321688464574422\" />\n\n\t\t<meta name=\"twitter:card\" content=\"summary_large_image\" />\n\n\t\t<meta name=\"twitter:site\" content=\"@huggingface\" />\n\n\t\t<meta name=\"twitter:image\" content=\"https://cdn-thumbnails.huggingface.co/social-thumbnails/models/fdtn-ai/Foundation-Sec-8B.png\" />\n\n\t\t<meta property=\"og:title\" content=\"fdtn-ai/Foundation-Sec-8B \u00b7 Hugging Face\" />\n\n\t\t<meta property=\"og:description\" content=\"We\u2019re on a journey to advance and democratize artificial intelligence through open source and open science.\" />\n\n\t\t<meta property=\"og:type\" content=\"website\" />\n\n\t\t<meta property=\"og:url\" content=\"https://huggingface.co/fdtn-ai/Foundation-Sec-8B\" />\n\n\t\t<meta property=\"og:image\" content=\"https://cdn-thumbnails.huggingface.co/social-thumbnails/models/fdtn-ai/Foundation-Sec-8B.png\" />\n\n\t\t<link rel=\"stylesheet\" href=\"/front/build/kube-1114502/style.css\" />\n\n\t\t<link rel=\"preconnect\" href=\"https://fonts.gstatic.com\" />\n\n\t\t<link\n\t\t\thref=\"https://fonts.googleapis.com/css2?family=Source+Sans+Pro:ital,wght@0,200;0,300;0,400;0,600;0,700;1,200;1,300;1,400;1,600;1,700&display=swap\"\n\t\t\trel=\"stylesheet\"\n\t\t/>\n\n\t\t<link\n\t\t\thref=\"https://fonts.googleapis.com/css2?family=IBM+Plex+Mono:wght@400;600;700&display=swap\"\n\t\t\trel=\"stylesheet\"\n\t\t/>\n\n\t\t<link\n\t\t\trel=\"preload\"\n\t\t\thref=\"https://cdnjs.cloudflare.com/ajax/libs/KaTeX/0.12.0/katex.min.css\"\n\t\t\tas=\"style\"\n\t\t\tonload=\"\n\t\t\t\tthis.onload = null;\n\t\t\t\tthis.rel = 'stylesheet';\n\t\t\t\"\n\t\t/>\n\n\t\t<noscript>\n\t\t\t<link rel=\"stylesheet\" href=\"https://cdnjs.cloudflare.com/ajax/libs/KaTeX/0.12.0/katex.min.css\" />\n\t\t</noscript>\n\t\t<script>const guestTheme = document.cookie.match(/theme=(\\w+)/)?.[1]; document.documentElement.classList.toggle('dark', guestTheme === 'dark' || ( (!guestTheme || guestTheme === 'system') && window.matchMedia('(prefers-color-scheme: dark)').matches));</script>\n<link rel=\"canonical\" href=\"https://huggingface.co/fdtn-ai/Foundation-Sec-8B\">  \n\t\t<title>fdtn-ai/Foundation-Sec-8B \u00b7 Hugging Face</title>\n\n\t\t<script defer src=\"/js/script.js\"></script>\n\n\t\t<script>\n\t\t\t((window.plausible =\n\t\t\t\twindow.plausible\n\t\t\t\t|| function () {\n\t\t\t\t\t(plausible.q = plausible.q || []).push(arguments);\n\t\t\t\t}),\n\t\t\t\t(plausible.init =\n\t\t\t\t\tplausible.init\n\t\t\t\t\t|| function (i) {\n\t\t\t\t\t\tplausible.o = i || {};\n\t\t\t\t\t}));\n\t\t\tplausible.init({\n\t\t\t\tcustomProperties: {\n\t\t\t\t\tloggedIn: \"false\",\n\t\t\t\t},\n\t\t\t\tendpoint: \"/api/event\",\n\t\t\t});\n\t\t</script>\n\n\t\t<script>\n\t\t\twindow.hubConfig = {\"features\":{\"signupDisabled\":false},\"sshGitUrl\":\"git@hf.co\",\"moonHttpUrl\":\"https:\\/\\/huggingface.co\",\"captchaApiKey\":\"bd5f2066-93dc-4bdd-a64b-a24646ca3859\",\"datasetViewerPublicUrl\":\"https:\\/\\/datasets-server.huggingface.co\",\"stripePublicKey\":\"pk_live_x2tdjFXBCvXo2FFmMybezpeM00J6gPCAAc\",\"environment\":\"production\",\"userAgent\":\"HuggingFace (production)\",\"spacesIframeDomain\":\"hf.space\",\"spacesApiUrl\":\"https:\\/\\/api.hf.space\",\"logoDev\":{\"apiUrl\":\"https:\\/\\/img.logo.dev\\/\",\"apiKey\":\"pk_UHS2HZOeRnaSOdDp7jbd5w\"}};\n\t\t\twindow.requestId = \"Root=1-69b3acd3-2bcdf2e64c38fd2311af04c0\";\n\t\t\twindow.featureFlags = {};\n\t\t</script>\n\t\t<script type=\"text/javascript\" src=\"https://de5282c3ca0c.edge.sdk.awswaf.com/de5282c3ca0c/526cf06acb0d/challenge.js\" defer></script> \n\t</head>\n\t<body class=\"flex flex-col min-h-dvh bg-white dark:bg-gray-950 text-black ModelPage\">\n\t\t<div class=\"flex min-h-dvh flex-col\"><div class=\"SVELTE_HYDRATER contents\" data-target=\"DeviceProvider\" data-props=\"{}\"></div> <div class=\"SVELTE_HYDRATER contents\" data-target=\"SystemThemeMonitor\" data-props=\"{&quot;isLoggedIn&quot;:false}\"></div> <div class=\"SVELTE_HYDRATER contents\" data-target=\"MainHeader\" data-props=\"{&quot;classNames&quot;:&quot;&quot;,&quot;isWide&quot;:false,&quot;isZh&quot;:false,&quot;isPro&quot;:false}\"><header class=\"border-b border-gray-100 \"><div class=\"w-full px-4 container flex h-16 items-center\"><div class=\"flex flex-1 items-center\"><a class=\"mr-5 flex flex-none items-center lg:mr-6\" href=\"/\" data-svelte-h=\"svelte-1otezr5\"><img alt=\"Hugging Face's logo\" class=\"w-7 md:mr-2\" src=\"/front/assets/huggingface_logo-noborder.svg\"> <span class=\"hidden whitespace-nowrap text-lg font-bold md:block\">Hugging Face</span></a> <div class=\"relative flex-1 lg:max-w-sm mr-2 sm:mr-4 md:mr-3 xl:mr-6\"><input autocomplete=\"off\" class=\"w-full dark:bg-gray-950 pl-8 form-input-alt h-9 pr-3 focus:shadow-xl \" name=\"\" placeholder=\"Search models, datasets, users...\"   spellcheck=\"false\" type=\"text\" value=\"\"> <svg class=\"absolute left-2.5 text-gray-400 top-1/2 transform -translate-y-1/2\" xmlns=\"http://www.w3.org/2000/svg\" xmlns:xlink=\"http://www.w3.org/1999/xlink\" aria-hidden=\"true\" focusable=\"false\" role=\"img\" width=\"1em\" height=\"1em\" preserveAspectRatio=\"xMidYMid meet\" viewBox=\"0 0 32 32\"><path d=\"M30 28.59L22.45 21A11 11 0 1 0 21 22.45L28.59 30zM5 14a9 9 0 1 1 9 9a9 9 0 0 1-9-9z\" fill=\"currentColor\"></path></svg> </div> <div class=\"flex flex-none items-center justify-center p-0.5 place-self-stretch lg:hidden\"><button class=\"relative z-40 flex h-6 w-8 items-center justify-center\" type=\"button\"><svg width=\"1em\" height=\"1em\" viewBox=\"0 0 10 10\" class=\"text-xl\" xmlns=\"http://www.w3.org/2000/svg\" xmlns:xlink=\"http://www.w3.org/1999/xlink\" aria-hidden=\"true\" focusable=\"false\" role=\"img\" preserveAspectRatio=\"xMidYMid meet\" fill=\"currentColor\"><path fill-rule=\"evenodd\" clip-rule=\"evenodd\" d=\"M1.65039 2.9999C1.65039 2.8066 1.80709 2.6499 2.00039 2.6499H8.00039C8.19369 2.6499 8.35039 2.8066 8.35039 2.9999C8.35039 3.1932 8.19369 3.3499 8.00039 3.3499H2.00039C1.80709 3.3499 1.65039 3.1932 1.65039 2.9999ZM1.65039 4.9999C1.65039 4.8066 1.80709 4.6499 2.00039 4.6499H8.00039C8.19369 4.6499 8.35039 4.8066 8.35039 4.9999C8.35039 5.1932 8.19369 5.3499 8.00039 5.3499H2.00039C1.80709 5.3499 1.65039 5.1932 1.65039 4.9999ZM2.00039 6.6499C1.80709 6.6499 1.65039 6.8066 1.65039 6.9999C1.65039 7.1932 1.80709 7.3499 2.00039 7.3499H8.00039C8.19369 7.3499 8.35039 7.1932 8.35039 6.9999C8.35039 6.8066 8.19369 6.6499 8.00039 6.6499H2.00039Z\"></path></svg> </button> </div></div> <nav aria-label=\"Main\" class=\"ml-auto hidden lg:block\"><ul class=\"flex items-center gap-x-1 2xl:gap-x-2\"><li class=\"hover:text-indigo-700\"><a class=\"group flex items-center px-2 py-0.5 dark:text-gray-300 dark:hover:text-gray-100\" href=\"/models\"><svg class=\"mr-1.5 text-gray-400 group-hover:text-indigo-500\" style=\"\" xmlns=\"http://www.w3.org/2000/svg\" xmlns:xlink=\"http://www.w3.org/1999/xlink\" aria-hidden=\"true\" focusable=\"false\" role=\"img\" width=\"1em\" height=\"1em\" preserveAspectRatio=\"xMidYMid meet\" viewBox=\"0 0 24 24\"><path class=\"uim-quaternary\" d=\"M20.23 7.24L12 12L3.77 7.24a1.98 1.98 0 0 1 .7-.71L11 2.76c.62-.35 1.38-.35 2 0l6.53 3.77c.29.173.531.418.7.71z\" opacity=\".25\" fill=\"currentColor\"></path><path class=\"uim-tertiary\" d=\"M12 12v9.5a2.09 2.09 0 0 1-.91-.21L4.5 17.48a2.003 2.003 0 0 1-1-1.73v-7.5a2.06 2.06 0 0 1 .27-1.01L12 12z\" opacity=\".5\" fill=\"currentColor\"></path><path class=\"uim-primary\" d=\"M20.5 8.25v7.5a2.003 2.003 0 0 1-1 1.73l-6.62 3.82c-.275.13-.576.198-.88.2V12l8.23-4.76c.175.308.268.656.27 1.01z\" fill=\"currentColor\"></path></svg> Models </a> </li><li class=\"hover:text-red-700\"><a class=\"group flex items-center px-2 py-0.5 dark:text-gray-300 dark:hover:text-gray-100\" href=\"/datasets\"><svg class=\"mr-1.5 text-gray-400 group-hover:text-red-500\" style=\"\" xmlns=\"http://www.w3.org/2000/svg\" xmlns:xlink=\"http://www.w3.org/1999/xlink\" aria-hidden=\"true\" focusable=\"false\" role=\"img\" width=\"1em\" height=\"1em\" preserveAspectRatio=\"xMidYMid meet\" viewBox=\"0 0 25 25\"><ellipse cx=\"12.5\" cy=\"5\" fill=\"currentColor\" fill-opacity=\"0.25\" rx=\"7.5\" ry=\"2\"></ellipse><path d=\"M12.5 15C16.6421 15 20 14.1046 20 13V20C20 21.1046 16.6421 22 12.5 22C8.35786 22 5 21.1046 5 20V13C5 14.1046 8.35786 15 12.5 15Z\" fill=\"currentColor\" opacity=\"0.5\"></path><path d=\"M12.5 7C16.6421 7 20 6.10457 20 5V11.5C20 12.6046 16.6421 13.5 12.5 13.5C8.35786 13.5 5 12.6046 5 11.5V5C5 6.10457 8.35786 7 12.5 7Z\" fill=\"currentColor\" opacity=\"0.5\"></path><path d=\"M5.23628 12C5.08204 12.1598 5 12.8273 5 13C5 14.1046 8.35786 15 12.5 15C16.6421 15 20 14.1046 20 13C20 12.8273 19.918 12.1598 19.7637 12C18.9311 12.8626 15.9947 13.5 12.5 13.5C9.0053 13.5 6.06886 12.8626 5.23628 12Z\" fill=\"currentColor\"></path></svg> Datasets </a> </li><li class=\"hover:text-blue-700\"><a class=\"group flex items-center px-2 py-0.5 dark:text-gray-300 dark:hover:text-gray-100\" href=\"/spaces\"><svg class=\"mr-1.5 text-gray-400 group-hover:text-blue-500\" xmlns=\"http://www.w3.org/2000/svg\" xmlns:xlink=\"http://www.w3.org/1999/xlink\" aria-hidden=\"true\" focusable=\"false\" role=\"img\" width=\"1em\" height=\"1em\" viewBox=\"0 0 25 25\"><path opacity=\".5\" d=\"M6.016 14.674v4.31h4.31v-4.31h-4.31ZM14.674 14.674v4.31h4.31v-4.31h-4.31ZM6.016 6.016v4.31h4.31v-4.31h-4.31Z\" fill=\"currentColor\"></path><path opacity=\".75\" fill-rule=\"evenodd\" clip-rule=\"evenodd\" d=\"M3 4.914C3 3.857 3.857 3 4.914 3h6.514c.884 0 1.628.6 1.848 1.414a5.171 5.171 0 0 1 7.31 7.31c.815.22 1.414.964 1.414 1.848v6.514A1.914 1.914 0 0 1 20.086 22H4.914A1.914 1.914 0 0 1 3 20.086V4.914Zm3.016 1.102v4.31h4.31v-4.31h-4.31Zm0 12.968v-4.31h4.31v4.31h-4.31Zm8.658 0v-4.31h4.31v4.31h-4.31Zm0-10.813a2.155 2.155 0 1 1 4.31 0 2.155 2.155 0 0 1-4.31 0Z\" fill=\"currentColor\"></path><path opacity=\".25\" d=\"M16.829 6.016a2.155 2.155 0 1 0 0 4.31 2.155 2.155 0 0 0 0-4.31Z\" fill=\"currentColor\"></path></svg> Spaces </a> </li><li class=\"hover:text-blue-800 dark:text-blue-400 dark:hover:text-blue-300 max-xl:hidden\"><a class=\"group flex items-center px-2 py-0.5 dark:text-gray-300 dark:hover:text-gray-100\" href=\"/storage\"><svg class=\"mr-1.5 text-gray-400 text-blue-600! dark:text-blue-500!\" xmlns=\"http://www.w3.org/2000/svg\" aria-hidden=\"true\" focusable=\"false\" role=\"img\" width=\"1em\" height=\"1em\" preserveAspectRatio=\"xMidYMid meet\" viewBox=\"0 0 48 48\" fill=\"none\"><path opacity=\"0.25\" d=\"M36 4H12C7.58172 4 4 7.58172 4 12V36C4 40.4183 7.58172 44 12 44H36C40.4183 44 44 40.4183 44 36V12C44 7.58172 40.4183 4 36 4Z\" fill=\"currentColor\"></path><path opacity=\"0.5\" d=\"M31 11H17C13.6863 11 11 13.6863 11 17V31C11 34.3137 13.6863 37 17 37H31C34.3137 37 37 34.3137 37 31V17C37 13.6863 34.3137 11 31 11Z\" fill=\"currentColor\"></path><path d=\"M27 18H21C19.3431 18 18 19.3431 18 21V27C18 28.6569 19.3431 30 21 30H27C28.6569 30 30 28.6569 30 27V21C30 19.3431 28.6569 18 27 18Z\" fill=\"currentColor\"></path></svg> Buckets <span class=\"ml-1.5 translate-y-px rounded bg-blue-600/15 px-1 py-px text-[.65rem] font-bold uppercase leading-tight text-blue-600 dark:bg-blue-500/20 dark:text-blue-300\" data-svelte-h=\"svelte-qvhwyw\">new</span></a> </li><li class=\"hover:text-yellow-700\"><a class=\"group flex items-center px-2 py-0.5 dark:text-gray-300 dark:hover:text-gray-100\" href=\"/docs\"><svg xmlns=\"http://www.w3.org/2000/svg\" xmlns:xlink=\"http://www.w3.org/1999/xlink\" aria-hidden=\"true\" role=\"img\" class=\"mr-1.5 text-gray-400 group-hover:text-yellow-500\" width=\"1em\" height=\"1em\" preserveAspectRatio=\"xMidYMid meet\" viewBox=\"0 0 16 16\"><path d=\"m2.28 3.7-.3.16a.67.67 0 0 0-.34.58v8.73l.01.04.02.07.01.04.03.06.02.04.02.03.04.06.05.05.04.04.06.04.06.04.08.04.08.02h.05l.07.02h.11l.04-.01.07-.02.03-.01.07-.03.22-.12a5.33 5.33 0 0 1 5.15.1.67.67 0 0 0 .66 0 5.33 5.33 0 0 1 5.33 0 .67.67 0 0 0 1-.58V4.36a.67.67 0 0 0-.34-.5l-.3-.17v7.78a.63.63 0 0 1-.87.59 4.9 4.9 0 0 0-4.35.35l-.65.39a.29.29 0 0 1-.15.04.29.29 0 0 1-.16-.04l-.65-.4a4.9 4.9 0 0 0-4.34-.34.63.63 0 0 1-.87-.59V3.7Z\" fill=\"currentColor\" class=\"dark:opacity-40\"></path><path fill-rule=\"evenodd\" clip-rule=\"evenodd\" d=\"M8 3.1a5.99 5.99 0 0 0-5.3-.43.66.66 0 0 0-.42.62v8.18c0 .45.46.76.87.59a4.9 4.9 0 0 1 4.34.35l.65.39c.05.03.1.04.16.04.05 0 .1-.01.15-.04l.65-.4a4.9 4.9 0 0 1 4.35-.34.63.63 0 0 0 .86-.59V3.3a.67.67 0 0 0-.41-.62 5.99 5.99 0 0 0-5.3.43l-.3.17L8 3.1Zm.73 1.87a.43.43 0 1 0-.86 0v5.48a.43.43 0 0 0 .86 0V4.97Z\" fill=\"currentColor\" class=\"opacity-40 dark:opacity-100\"></path><path d=\"M8.73 4.97a.43.43 0 1 0-.86 0v5.48a.43.43 0 1 0 .86 0V4.96Z\" fill=\"currentColor\" class=\"dark:opacity-40\"></path></svg> Docs </a> </li><li class=\"hover:text-black dark:hover:text-white max-2xl:hidden\"><a class=\"group flex items-center px-2 py-0.5 dark:text-gray-300 dark:hover:text-gray-100\" href=\"/enterprise\"><svg class=\"mr-1.5 text-gray-400 group-hover:text-black dark:group-hover:text-white\" xmlns=\"http://www.w3.org/2000/svg\" fill=\"none\" aria-hidden=\"true\" focusable=\"false\" role=\"img\" width=\"1em\" height=\"1em\" preserveAspectRatio=\"xMidYMid meet\" viewBox=\"0 0 12 12\"><path fill-rule=\"evenodd\" clip-rule=\"evenodd\" d=\"M4.9 1.35a3.16 3.16 0 0 0-2.8 2.07L.37 8.58C0 9.71.7 10.65 1.86 10.65H7.3a3.2 3.2 0 0 0 2.84-2.07l1.67-5.16c.36-1.13-.3-2.07-1.46-2.07H4.91Zm.4 2.07L3.57 8.47h3.57l.36-1.12H5.4l.28-.91h1.75l.4-1.1H6.07l.3-.83h2l.36-1.1H5.27h.04Z\" fill=\"currentColor\"></path></svg> Enterprise </a> </li> <li data-svelte-h=\"svelte-1gnwgit\"><a class=\"group flex items-center px-2 py-0.5 dark:text-gray-300 dark:hover:text-gray-100\" href=\"/pricing\">Pricing</a></li> <li><div class=\"relative group\"> <button class=\"px-2 py-0.5 hover:text-gray-500 dark:hover:text-gray-600 flex items-center \" type=\"button\"> <svg class=\" text-gray-500 w-5 group-hover:text-gray-400 dark:text-gray-300 dark:group-hover:text-gray-100\" xmlns=\"http://www.w3.org/2000/svg\" xmlns:xlink=\"http://www.w3.org/1999/xlink\" aria-hidden=\"true\" focusable=\"false\" role=\"img\" width=\"1em\" height=\"1em\" viewBox=\"0 0 32 18\" preserveAspectRatio=\"xMidYMid meet\"><path fill-rule=\"evenodd\" clip-rule=\"evenodd\" d=\"M14.4504 3.30221C14.4504 2.836 14.8284 2.45807 15.2946 2.45807H28.4933C28.9595 2.45807 29.3374 2.836 29.3374 3.30221C29.3374 3.76842 28.9595 4.14635 28.4933 4.14635H15.2946C14.8284 4.14635 14.4504 3.76842 14.4504 3.30221Z\" fill=\"currentColor\"></path><path fill-rule=\"evenodd\" clip-rule=\"evenodd\" d=\"M14.4504 9.00002C14.4504 8.53382 14.8284 8.15588 15.2946 8.15588H28.4933C28.9595 8.15588 29.3374 8.53382 29.3374 9.00002C29.3374 9.46623 28.9595 9.84417 28.4933 9.84417H15.2946C14.8284 9.84417 14.4504 9.46623 14.4504 9.00002Z\" fill=\"currentColor\"></path><path fill-rule=\"evenodd\" clip-rule=\"evenodd\" d=\"M14.4504 14.6978C14.4504 14.2316 14.8284 13.8537 15.2946 13.8537H28.4933C28.9595 13.8537 29.3374 14.2316 29.3374 14.6978C29.3374 15.164 28.9595 15.542 28.4933 15.542H15.2946C14.8284 15.542 14.4504 15.164 14.4504 14.6978Z\" fill=\"currentColor\"></path><path fill-rule=\"evenodd\" clip-rule=\"evenodd\" d=\"M1.94549 6.87377C2.27514 6.54411 2.80962 6.54411 3.13928 6.87377L6.23458 9.96907L9.32988 6.87377C9.65954 6.54411 10.194 6.54411 10.5237 6.87377C10.8533 7.20343 10.8533 7.73791 10.5237 8.06756L6.23458 12.3567L1.94549 8.06756C1.61583 7.73791 1.61583 7.20343 1.94549 6.87377Z\" fill=\"currentColor\"></path></svg>  </button>   </div></li> <li data-svelte-h=\"svelte-vattrg\"><hr class=\"h-5 w-0.5 border-none bg-gray-100 dark:bg-gray-800\"></li> <li data-svelte-h=\"svelte-8rorfs\"><a class=\"block cursor-pointer whitespace-nowrap px-2 py-0.5 hover:text-gray-500 dark:text-gray-300 dark:hover:text-gray-100\" href=\"/login\">Log In</a></li> <li data-svelte-h=\"svelte-3jq805\"><a class=\"whitespace-nowrap rounded-full border border-transparent bg-gray-900 px-3 py-1 leading-none text-white hover:border-black hover:bg-white hover:text-black\" href=\"/join\">Sign Up</a></li></ul></nav></div></header></div>    <div class=\"SVELTE_HYDRATER contents\" data-target=\"SSOBanner\" data-props=\"{}\"></div>  <main class=\"flex flex-1 flex-col\"> <div class=\"SVELTE_HYDRATER contents\" data-target=\"ModelHeader\" data-props=\"{&quot;activeTab&quot;:&quot;modelCard&quot;,&quot;author&quot;:{&quot;_id&quot;:&quot;67cb6bcf560c3dcbb1a9c8b6&quot;,&quot;avatarUrl&quot;:&quot;https://cdn-avatars.huggingface.co/v1/production/uploads/6573a9fe769f3ee9bdf4d9c7/MfBxEGubvNKGKnWcmR_Cu.png&quot;,&quot;fullname&quot;:&quot;Cisco Foundation AI&quot;,&quot;name&quot;:&quot;fdtn-ai&quot;,&quot;type&quot;:&quot;org&quot;,&quot;isHf&quot;:false,&quot;isHfAdmin&quot;:false,&quot;isMod&quot;:false,&quot;plan&quot;:&quot;team&quot;,&quot;followerCount&quot;:510,&quot;isUserFollowing&quot;:false},&quot;canReadRepoSettings&quot;:false,&quot;canWriteRepoContent&quot;:false,&quot;canDisable&quot;:false,&quot;model&quot;:{&quot;author&quot;:&quot;fdtn-ai&quot;,&quot;cardData&quot;:{&quot;base_model&quot;:[&quot;meta-llama/Llama-3.1-8B&quot;],&quot;language&quot;:[&quot;en&quot;],&quot;library_name&quot;:&quot;transformers&quot;,&quot;license&quot;:&quot;apache-2.0&quot;,&quot;pipeline_tag&quot;:&quot;text-generation&quot;,&quot;tags&quot;:[&quot;security&quot;]},&quot;cardExists&quot;:true,&quot;config&quot;:{&quot;architectures&quot;:[&quot;LlamaForCausalLM&quot;],&quot;model_type&quot;:&quot;llama&quot;,&quot;tokenizer_config&quot;:{&quot;bos_token&quot;:&quot;&lt;|begin_of_text|>&quot;,&quot;eos_token&quot;:&quot;&lt;|end_of_text|>&quot;,&quot;pad_token&quot;:&quot;&lt;|end_of_text|>&quot;}},&quot;createdAt&quot;:&quot;2025-04-26T17:20:37.000Z&quot;,&quot;discussionsDisabled&quot;:false,&quot;discussionsSorting&quot;:&quot;recently-created&quot;,&quot;downloads&quot;:5992,&quot;downloadsAllTime&quot;:195598,&quot;id&quot;:&quot;fdtn-ai/Foundation-Sec-8B&quot;,&quot;isLikedByUser&quot;:false,&quot;availableInferenceProviders&quot;:[{&quot;provider&quot;:&quot;featherless-ai&quot;,&quot;modelStatus&quot;:&quot;live&quot;,&quot;providerStatus&quot;:&quot;live&quot;,&quot;providerId&quot;:&quot;fdtn-ai/Foundation-Sec-8B&quot;,&quot;task&quot;:&quot;text-generation&quot;,&quot;adapterWeightsPath&quot;:&quot;model-00001-of-00004.safetensors&quot;,&quot;isCheapestPricingOutput&quot;:false,&quot;isFastestThroughput&quot;:false,&quot;isModelAuthor&quot;:false}],&quot;showHuggingChatEntry&quot;:false,&quot;inference&quot;:&quot;warm&quot;,&quot;lastModified&quot;:&quot;2025-08-26T01:32:36.000Z&quot;,&quot;likes&quot;:296,&quot;pipeline_tag&quot;:&quot;text-generation&quot;,&quot;library_name&quot;:&quot;transformers&quot;,&quot;librariesOther&quot;:[],&quot;trackDownloads&quot;:true,&quot;model-index&quot;:null,&quot;private&quot;:false,&quot;repoType&quot;:&quot;model&quot;,&quot;gated&quot;:false,&quot;tags&quot;:[&quot;transformers&quot;,&quot;safetensors&quot;,&quot;llama&quot;,&quot;text-generation&quot;,&quot;security&quot;,&quot;en&quot;,&quot;arxiv:2504.21039&quot;,&quot;base_model:meta-llama/Llama-3.1-8B&quot;,&quot;base_model:finetune:meta-llama/Llama-3.1-8B&quot;,&quot;license:apache-2.0&quot;,&quot;text-generation-inference&quot;,&quot;endpoints_compatible&quot;,&quot;region:us&quot;],&quot;tag_objs&quot;:[{&quot;id&quot;:&quot;text-generation&quot;,&quot;label&quot;:&quot;Text Generation&quot;,&quot;type&quot;:&quot;pipeline_tag&quot;,&quot;subType&quot;:&quot;nlp&quot;},{&quot;id&quot;:&quot;transformers&quot;,&quot;label&quot;:&quot;Transformers&quot;,&quot;type&quot;:&quot;library&quot;},{&quot;id&quot;:&quot;safetensors&quot;,&quot;label&quot;:&quot;Safetensors&quot;,&quot;type&quot;:&quot;library&quot;},{&quot;id&quot;:&quot;en&quot;,&quot;label&quot;:&quot;English&quot;,&quot;type&quot;:&quot;language&quot;},{&quot;id&quot;:&quot;llama&quot;,&quot;label&quot;:&quot;llama&quot;,&quot;type&quot;:&quot;other&quot;,&quot;clickable&quot;:true},{&quot;id&quot;:&quot;security&quot;,&quot;label&quot;:&quot;security&quot;,&quot;type&quot;:&quot;other&quot;,&quot;clickable&quot;:true},{&quot;id&quot;:&quot;base_model:meta-llama/Llama-3.1-8B&quot;,&quot;label&quot;:&quot;base_model:meta-llama/Llama-3.1-8B&quot;,&quot;type&quot;:&quot;other&quot;,&quot;clickable&quot;:true},{&quot;id&quot;:&quot;base_model:finetune:meta-llama/Llama-3.1-8B&quot;,&quot;label&quot;:&quot;base_model:finetune:meta-llama/Llama-3.1-8B&quot;,&quot;type&quot;:&quot;other&quot;,&quot;clickable&quot;:true},{&quot;id&quot;:&quot;text-generation-inference&quot;,&q",
  "text_excerpt": "const guestTheme = document.cookie.match(/theme=(\\w+)/)?.[1]; document.documentElement.classList.toggle('dark', guestTheme === 'dark' || ( (!guestTheme || guestTheme === 'system') && window.matchMedia('(prefers-color-scheme: dark)').matches)); fdtn-ai/Foundation-Sec-8B \u00b7 Hugging Face ((window.plausible = window.plausible || function () { (plausible.q = plausible.q || []).push(arguments); }), (plausible.init = plausible.init || function (i) { plausible.o = i || {}; })); plausible.init({ customProperties: { loggedIn: \"false\", }, endpoint: \"/api/event\", }); window.hubConfig = {\"features\":{\"signupDisabled\":false},\"sshGitUrl\":\"git@hf.co\",\"moonHttpUrl\":\"https:\\/\\/huggingface.co\",\"captchaApiKey\":\"bd5f2066-93dc-4bdd-a64b-a24646ca3859\",\"datasetViewerPublicUrl\":\"https:\\/\\/datasets-server.huggingface.co\",\"stripePublicKey\":\"pk_live_x2tdjFXBCvXo2FFmMybezpeM00J6gPCAAc\",\"environment\":\"production\",\"userAgent\":\"HuggingFace (production)\",\"spacesIframeDomain\":\"hf.space\",\"spacesApiUrl\":\"https:\\/\\/api.hf.space\",\"logoDev\":{\"apiUrl\":\"https:\\/\\/img.logo.dev\\/\",\"apiKey\":\"pk_UHS2HZOeRnaSOdDp7jbd5w\"}}; window.requestId = \"Root=1-69b3acd3-2bcdf2e64c38fd2311af04c0\"; window.featureFlags = {}; Hugging Face Models Datasets Spaces Buckets new Docs Enterprise Pricing Log In Sign Up &quot;,&quot;eos_token&quot;:&quot;&lt;|end_of_text|>&quot;,&quot;pad_token&quot;:&quot;&lt;|end_of_text|>&quot;}},&quot;createdAt&quot;:&quot;2025-04-26T17:20:37.000Z&quot;,&quot;discussionsDisabled&quot;:false,&quot;discussionsSorting&quot;:&quot;recently-created&quot;,&quot;downloads&quot;:5992,&quot;downloadsAllTime&quot;:195598,&quot;id&quot;:&quot;fdtn-ai/Foundation-Sec-8B&quot;,&quot;isLikedByUser&quot;:false,&quot;availableInferenceProviders&quot;:[{&quot;provider&quot;:&quot;featherless-ai&quot;,&quot;modelStatus&quot;:&quot;live&quot;,&quot;providerStatus&quot;:&quot;live&quot;,&quot;providerId&quot;:&quot;fdtn-ai/Foundation-Sec-8B&quot;,&quot;task&quot;:&quot;text-generation&quot;,&quot;adapterWeightsPath&quot;:&quot;model-00001-of-00004.safetensors&quot;,&quot;isCheapestPricingOutput&quot;:false,&quot;isFastestThroughput&quot;:false,&quot;isModelAuthor&quot;:false}],&quot;showHuggingChatEntry&quot;:false,&quot;inference&quot;:&quot;warm&quot;,&quot;lastModified&quot;:&quot;2025-08-26T01:32:36.000Z&quot;,&quot;likes&quot;:296,&quot;pipeline_tag&quot;:&quot;text-generation&quot;,&quot;library_name&quot;:&quot;transformers&quot;,&quot;librariesOther&quot;:[],&quot;trackDownloads&quot;:true,&quot;model-index&quot;:null,&quot;private&quot;:false,&quot;repoType&quot;:&quot;model&quot;,&quot;gated&quot;:false,&quot;tags&quot;:[&quot;transformers&quot;,&quot;safetensors&quot;,&quot;llama&quot;,&quot;text-generation&quot;,&quot;security&quot;,&quot;en&quot;,&quot;arxiv:2504.21039&quot;,&quot;base_model:meta-llama/Llama-3.1-8B&quot;,&quot;base_model:finetune:meta-llama/Llama-3.1-8B&quot;,&quot;license:apache-2.0&quot;,&quot;text-generation-inference&quot;,&quot;endpoints_compatible&quot;,&quot;region:us&quot;],&quot;tag_objs&quot;:[{&quot;id&quot;:&quot;text-generation&quot;,&quot;label&quot;:&quot;Text Generation&quot;,&quot;type&quot;:&quot;pipeline_tag&quot;,&quot;subType&quot;:&quot;nlp&quot;},{&quot;id&quot;:&quot;transformers&quot;,&quot;label&quot;:&quot;Transformers&quot;,&quot;type&quot;:&quot;library&quot;},{&quot;id&quot;:&quot;safetensors&quot;,&quot;label&quot;:&quot;Safetensors&quot;,&quot;type&quot;:&quot;library&quot;},{&quot;id&quot;:&quot;en&quot;,&quot;label&quot;:&quot;English&quot;,&quot;type&quot;:&quot;language&quot;},{&quot;id&quot;:&quot;llama&quot;,&quot;label&quot;:&quot;llama&quot;,&quot;type&quot;:&quot;other&quot;,&quot;clickable&quot;:true},{&quot;id&quot;:&quot;security&quot;,&quot;label&quot;:&quot;security&quot;,&quot;type&quot;:&quot;other&quot;,&quot;clickable&quot;:true},{&quot;id&quot;:&quot;base_model:meta-llama/Llama-3.1-8B&quot;,&quot;label&quot;:&quot;base_model:meta-llama/Llama-3.1-8B&quot;,&quot;type&quot;:&quot;other&quot;,&quot;clickable&quot;:true},{&quot;id&quot;:&quot;base_model:finetune:meta-llama/Llama-3.1-8B&quot;,&quot;label&quot;:&quot;base_model:finetune:meta-llama/Llama-3.1-8B&quot;,&quot;type&quot;:&quot;other&quot;,&quot;clickable&quot;:true},{&quot;id&quot;:&quot;text-generation-inference&quot;,&q",
  "truncated": true,
  "insecure_tls_retry_used": false,
  "timestamp": "2026-03-13T06:21:07.285564+00:00"
}
scrape_page

Input:
{
  "url": "https://huggingface.co/segolilylabs/Lily-Cybersecurity-7B-v0.2",
  "max_chars": 20000
}
Result:
{
  "url": "https://huggingface.co/segolilylabs/Lily-Cybersecurity-7B-v0.2",
  "final_url": "https://huggingface.co/segolilylabs/Lily-Cybersecurity-7B-v0.2",
  "status_code": 200,
  "content_type": "text/html; charset=utf-8",
  "title": "segolilylabs/Lily-Cybersecurity-7B-v0.2 \u00b7 Hugging Face",
  "html_char_count": 132420,
  "html": "<!doctype html>\n<html class=\"\">\n\t<head>\n\t\t<meta charset=\"utf-8\" />\n\n\t\t<meta name=\"viewport\" content=\"width=device-width, initial-scale=1.0, user-scalable=no\" />\n\n\t\t<meta name=\"description\" content=\"We\u2019re on a journey to advance and democratize artificial intelligence through open source and open science.\" />\n\n\t\t<meta property=\"fb:app_id\" content=\"1321688464574422\" />\n\n\t\t<meta name=\"twitter:card\" content=\"summary_large_image\" />\n\n\t\t<meta name=\"twitter:site\" content=\"@huggingface\" />\n\n\t\t<meta name=\"twitter:image\" content=\"https://cdn-thumbnails.huggingface.co/social-thumbnails/models/segolilylabs/Lily-Cybersecurity-7B-v0.2.png\" />\n\n\t\t<meta property=\"og:title\" content=\"segolilylabs/Lily-Cybersecurity-7B-v0.2 \u00b7 Hugging Face\" />\n\n\t\t<meta property=\"og:description\" content=\"We\u2019re on a journey to advance and democratize artificial intelligence through open source and open science.\" />\n\n\t\t<meta property=\"og:type\" content=\"website\" />\n\n\t\t<meta property=\"og:url\" content=\"https://huggingface.co/segolilylabs/Lily-Cybersecurity-7B-v0.2\" />\n\n\t\t<meta property=\"og:image\" content=\"https://cdn-thumbnails.huggingface.co/social-thumbnails/models/segolilylabs/Lily-Cybersecurity-7B-v0.2.png\" />\n\n\t\t<link rel=\"stylesheet\" href=\"/front/build/kube-1114502/style.css\" />\n\n\t\t<link rel=\"preconnect\" href=\"https://fonts.gstatic.com\" />\n\n\t\t<link\n\t\t\thref=\"https://fonts.googleapis.com/css2?family=Source+Sans+Pro:ital,wght@0,200;0,300;0,400;0,600;0,700;1,200;1,300;1,400;1,600;1,700&display=swap\"\n\t\t\trel=\"stylesheet\"\n\t\t/>\n\n\t\t<link\n\t\t\thref=\"https://fonts.googleapis.com/css2?family=IBM+Plex+Mono:wght@400;600;700&display=swap\"\n\t\t\trel=\"stylesheet\"\n\t\t/>\n\n\t\t<link\n\t\t\trel=\"preload\"\n\t\t\thref=\"https://cdnjs.cloudflare.com/ajax/libs/KaTeX/0.12.0/katex.min.css\"\n\t\t\tas=\"style\"\n\t\t\tonload=\"\n\t\t\t\tthis.onload = null;\n\t\t\t\tthis.rel = 'stylesheet';\n\t\t\t\"\n\t\t/>\n\n\t\t<noscript>\n\t\t\t<link rel=\"stylesheet\" href=\"https://cdnjs.cloudflare.com/ajax/libs/KaTeX/0.12.0/katex.min.css\" />\n\t\t</noscript>\n\t\t<script>const guestTheme = document.cookie.match(/theme=(\\w+)/)?.[1]; document.documentElement.classList.toggle('dark', guestTheme === 'dark' || ( (!guestTheme || guestTheme === 'system') && window.matchMedia('(prefers-color-scheme: dark)').matches));</script>\n<link rel=\"canonical\" href=\"https://huggingface.co/segolilylabs/Lily-Cybersecurity-7B-v0.2\">  \n\t\t<title>segolilylabs/Lily-Cybersecurity-7B-v0.2 \u00b7 Hugging Face</title>\n\n\t\t<script defer src=\"/js/script.js\"></script>\n\n\t\t<script>\n\t\t\t((window.plausible =\n\t\t\t\twindow.plausible\n\t\t\t\t|| function () {\n\t\t\t\t\t(plausible.q = plausible.q || []).push(arguments);\n\t\t\t\t}),\n\t\t\t\t(plausible.init =\n\t\t\t\t\tplausible.init\n\t\t\t\t\t|| function (i) {\n\t\t\t\t\t\tplausible.o = i || {};\n\t\t\t\t\t}));\n\t\t\tplausible.init({\n\t\t\t\tcustomProperties: {\n\t\t\t\t\tloggedIn: \"false\",\n\t\t\t\t},\n\t\t\t\tendpoint: \"/api/event\",\n\t\t\t});\n\t\t</script>\n\n\t\t<script>\n\t\t\twindow.hubConfig = {\"features\":{\"signupDisabled\":false},\"sshGitUrl\":\"git@hf.co\",\"moonHttpUrl\":\"https:\\/\\/huggingface.co\",\"captchaApiKey\":\"bd5f2066-93dc-4bdd-a64b-a24646ca3859\",\"datasetViewerPublicUrl\":\"https:\\/\\/datasets-server.huggingface.co\",\"stripePublicKey\":\"pk_live_x2tdjFXBCvXo2FFmMybezpeM00J6gPCAAc\",\"environment\":\"production\",\"userAgent\":\"HuggingFace (production)\",\"spacesIframeDomain\":\"hf.space\",\"spacesApiUrl\":\"https:\\/\\/api.hf.space\",\"logoDev\":{\"apiUrl\":\"https:\\/\\/img.logo.dev\\/\",\"apiKey\":\"pk_UHS2HZOeRnaSOdDp7jbd5w\"}};\n\t\t\twindow.requestId = \"Root=1-69b3acd3-63d253ed0c6d5901783917be\";\n\t\t\twindow.featureFlags = {};\n\t\t</script>\n\t\t<script type=\"text/javascript\" src=\"https://de5282c3ca0c.edge.sdk.awswaf.com/de5282c3ca0c/526cf06acb0d/challenge.js\" defer></script> \n\t</head>\n\t<body class=\"flex flex-col min-h-dvh bg-white dark:bg-gray-950 text-black ModelPage\">\n\t\t<div class=\"flex min-h-dvh flex-col\"><div class=\"SVELTE_HYDRATER contents\" data-target=\"DeviceProvider\" data-props=\"{}\"></div> <div class=\"SVELTE_HYDRATER contents\" data-target=\"SystemThemeMonitor\" data-props=\"{&quot;isLoggedIn&quot;:false}\"></div> <div class=\"SVELTE_HYDRATER contents\" data-target=\"MainHeader\" data-props=\"{&quot;classNames&quot;:&quot;&quot;,&quot;isWide&quot;:false,&quot;isZh&quot;:false,&quot;isPro&quot;:false}\"><header class=\"border-b border-gray-100 \"><div class=\"w-full px-4 container flex h-16 items-center\"><div class=\"flex flex-1 items-center\"><a class=\"mr-5 flex flex-none items-center lg:mr-6\" href=\"/\" data-svelte-h=\"svelte-1otezr5\"><img alt=\"Hugging Face's logo\" class=\"w-7 md:mr-2\" src=\"/front/assets/huggingface_logo-noborder.svg\"> <span class=\"hidden whitespace-nowrap text-lg font-bold md:block\">Hugging Face</span></a> <div class=\"relative flex-1 lg:max-w-sm mr-2 sm:mr-4 md:mr-3 xl:mr-6\"><input autocomplete=\"off\" class=\"w-full dark:bg-gray-950 pl-8 form-input-alt h-9 pr-3 focus:shadow-xl \" name=\"\" placeholder=\"Search models, datasets, users...\"   spellcheck=\"false\" type=\"text\" value=\"\"> <svg class=\"absolute left-2.5 text-gray-400 top-1/2 transform -translate-y-1/2\" xmlns=\"http://www.w3.org/2000/svg\" xmlns:xlink=\"http://www.w3.org/1999/xlink\" aria-hidden=\"true\" focusable=\"false\" role=\"img\" width=\"1em\" height=\"1em\" preserveAspectRatio=\"xMidYMid meet\" viewBox=\"0 0 32 32\"><path d=\"M30 28.59L22.45 21A11 11 0 1 0 21 22.45L28.59 30zM5 14a9 9 0 1 1 9 9a9 9 0 0 1-9-9z\" fill=\"currentColor\"></path></svg> </div> <div class=\"flex flex-none items-center justify-center p-0.5 place-self-stretch lg:hidden\"><button class=\"relative z-40 flex h-6 w-8 items-center justify-center\" type=\"button\"><svg width=\"1em\" height=\"1em\" viewBox=\"0 0 10 10\" class=\"text-xl\" xmlns=\"http://www.w3.org/2000/svg\" xmlns:xlink=\"http://www.w3.org/1999/xlink\" aria-hidden=\"true\" focusable=\"false\" role=\"img\" preserveAspectRatio=\"xMidYMid meet\" fill=\"currentColor\"><path fill-rule=\"evenodd\" clip-rule=\"evenodd\" d=\"M1.65039 2.9999C1.65039 2.8066 1.80709 2.6499 2.00039 2.6499H8.00039C8.19369 2.6499 8.35039 2.8066 8.35039 2.9999C8.35039 3.1932 8.19369 3.3499 8.00039 3.3499H2.00039C1.80709 3.3499 1.65039 3.1932 1.65039 2.9999ZM1.65039 4.9999C1.65039 4.8066 1.80709 4.6499 2.00039 4.6499H8.00039C8.19369 4.6499 8.35039 4.8066 8.35039 4.9999C8.35039 5.1932 8.19369 5.3499 8.00039 5.3499H2.00039C1.80709 5.3499 1.65039 5.1932 1.65039 4.9999ZM2.00039 6.6499C1.80709 6.6499 1.65039 6.8066 1.65039 6.9999C1.65039 7.1932 1.80709 7.3499 2.00039 7.3499H8.00039C8.19369 7.3499 8.35039 7.1932 8.35039 6.9999C8.35039 6.8066 8.19369 6.6499 8.00039 6.6499H2.00039Z\"></path></svg> </button> </div></div> <nav aria-label=\"Main\" class=\"ml-auto hidden lg:block\"><ul class=\"flex items-center gap-x-1 2xl:gap-x-2\"><li class=\"hover:text-indigo-700\"><a class=\"group flex items-center px-2 py-0.5 dark:text-gray-300 dark:hover:text-gray-100\" href=\"/models\"><svg class=\"mr-1.5 text-gray-400 group-hover:text-indigo-500\" style=\"\" xmlns=\"http://www.w3.org/2000/svg\" xmlns:xlink=\"http://www.w3.org/1999/xlink\" aria-hidden=\"true\" focusable=\"false\" role=\"img\" width=\"1em\" height=\"1em\" preserveAspectRatio=\"xMidYMid meet\" viewBox=\"0 0 24 24\"><path class=\"uim-quaternary\" d=\"M20.23 7.24L12 12L3.77 7.24a1.98 1.98 0 0 1 .7-.71L11 2.76c.62-.35 1.38-.35 2 0l6.53 3.77c.29.173.531.418.7.71z\" opacity=\".25\" fill=\"currentColor\"></path><path class=\"uim-tertiary\" d=\"M12 12v9.5a2.09 2.09 0 0 1-.91-.21L4.5 17.48a2.003 2.003 0 0 1-1-1.73v-7.5a2.06 2.06 0 0 1 .27-1.01L12 12z\" opacity=\".5\" fill=\"currentColor\"></path><path class=\"uim-primary\" d=\"M20.5 8.25v7.5a2.003 2.003 0 0 1-1 1.73l-6.62 3.82c-.275.13-.576.198-.88.2V12l8.23-4.76c.175.308.268.656.27 1.01z\" fill=\"currentColor\"></path></svg> Models </a> </li><li class=\"hover:text-red-700\"><a class=\"group flex items-center px-2 py-0.5 dark:text-gray-300 dark:hover:text-gray-100\" href=\"/datasets\"><svg class=\"mr-1.5 text-gray-400 group-hover:text-red-500\" style=\"\" xmlns=\"http://www.w3.org/2000/svg\" xmlns:xlink=\"http://www.w3.org/1999/xlink\" aria-hidden=\"true\" focusable=\"false\" role=\"img\" width=\"1em\" height=\"1em\" preserveAspectRatio=\"xMidYMid meet\" viewBox=\"0 0 25 25\"><ellipse cx=\"12.5\" cy=\"5\" fill=\"currentColor\" fill-opacity=\"0.25\" rx=\"7.5\" ry=\"2\"></ellipse><path d=\"M12.5 15C16.6421 15 20 14.1046 20 13V20C20 21.1046 16.6421 22 12.5 22C8.35786 22 5 21.1046 5 20V13C5 14.1046 8.35786 15 12.5 15Z\" fill=\"currentColor\" opacity=\"0.5\"></path><path d=\"M12.5 7C16.6421 7 20 6.10457 20 5V11.5C20 12.6046 16.6421 13.5 12.5 13.5C8.35786 13.5 5 12.6046 5 11.5V5C5 6.10457 8.35786 7 12.5 7Z\" fill=\"currentColor\" opacity=\"0.5\"></path><path d=\"M5.23628 12C5.08204 12.1598 5 12.8273 5 13C5 14.1046 8.35786 15 12.5 15C16.6421 15 20 14.1046 20 13C20 12.8273 19.918 12.1598 19.7637 12C18.9311 12.8626 15.9947 13.5 12.5 13.5C9.0053 13.5 6.06886 12.8626 5.23628 12Z\" fill=\"currentColor\"></path></svg> Datasets </a> </li><li class=\"hover:text-blue-700\"><a class=\"group flex items-center px-2 py-0.5 dark:text-gray-300 dark:hover:text-gray-100\" href=\"/spaces\"><svg class=\"mr-1.5 text-gray-400 group-hover:text-blue-500\" xmlns=\"http://www.w3.org/2000/svg\" xmlns:xlink=\"http://www.w3.org/1999/xlink\" aria-hidden=\"true\" focusable=\"false\" role=\"img\" width=\"1em\" height=\"1em\" viewBox=\"0 0 25 25\"><path opacity=\".5\" d=\"M6.016 14.674v4.31h4.31v-4.31h-4.31ZM14.674 14.674v4.31h4.31v-4.31h-4.31ZM6.016 6.016v4.31h4.31v-4.31h-4.31Z\" fill=\"currentColor\"></path><path opacity=\".75\" fill-rule=\"evenodd\" clip-rule=\"evenodd\" d=\"M3 4.914C3 3.857 3.857 3 4.914 3h6.514c.884 0 1.628.6 1.848 1.414a5.171 5.171 0 0 1 7.31 7.31c.815.22 1.414.964 1.414 1.848v6.514A1.914 1.914 0 0 1 20.086 22H4.914A1.914 1.914 0 0 1 3 20.086V4.914Zm3.016 1.102v4.31h4.31v-4.31h-4.31Zm0 12.968v-4.31h4.31v4.31h-4.31Zm8.658 0v-4.31h4.31v4.31h-4.31Zm0-10.813a2.155 2.155 0 1 1 4.31 0 2.155 2.155 0 0 1-4.31 0Z\" fill=\"currentColor\"></path><path opacity=\".25\" d=\"M16.829 6.016a2.155 2.155 0 1 0 0 4.31 2.155 2.155 0 0 0 0-4.31Z\" fill=\"currentColor\"></path></svg> Spaces </a> </li><li class=\"hover:text-blue-800 dark:text-blue-400 dark:hover:text-blue-300 max-xl:hidden\"><a class=\"group flex items-center px-2 py-0.5 dark:text-gray-300 dark:hover:text-gray-100\" href=\"/storage\"><svg class=\"mr-1.5 text-gray-400 text-blue-600! dark:text-blue-500!\" xmlns=\"http://www.w3.org/2000/svg\" aria-hidden=\"true\" focusable=\"false\" role=\"img\" width=\"1em\" height=\"1em\" preserveAspectRatio=\"xMidYMid meet\" viewBox=\"0 0 48 48\" fill=\"none\"><path opacity=\"0.25\" d=\"M36 4H12C7.58172 4 4 7.58172 4 12V36C4 40.4183 7.58172 44 12 44H36C40.4183 44 44 40.4183 44 36V12C44 7.58172 40.4183 4 36 4Z\" fill=\"currentColor\"></path><path opacity=\"0.5\" d=\"M31 11H17C13.6863 11 11 13.6863 11 17V31C11 34.3137 13.6863 37 17 37H31C34.3137 37 37 34.3137 37 31V17C37 13.6863 34.3137 11 31 11Z\" fill=\"currentColor\"></path><path d=\"M27 18H21C19.3431 18 18 19.3431 18 21V27C18 28.6569 19.3431 30 21 30H27C28.6569 30 30 28.6569 30 27V21C30 19.3431 28.6569 18 27 18Z\" fill=\"currentColor\"></path></svg> Buckets <span class=\"ml-1.5 translate-y-px rounded bg-blue-600/15 px-1 py-px text-[.65rem] font-bold uppercase leading-tight text-blue-600 dark:bg-blue-500/20 dark:text-blue-300\" data-svelte-h=\"svelte-qvhwyw\">new</span></a> </li><li class=\"hover:text-yellow-700\"><a class=\"group flex items-center px-2 py-0.5 dark:text-gray-300 dark:hover:text-gray-100\" href=\"/docs\"><svg xmlns=\"http://www.w3.org/2000/svg\" xmlns:xlink=\"http://www.w3.org/1999/xlink\" aria-hidden=\"true\" role=\"img\" class=\"mr-1.5 text-gray-400 group-hover:text-yellow-500\" width=\"1em\" height=\"1em\" preserveAspectRatio=\"xMidYMid meet\" viewBox=\"0 0 16 16\"><path d=\"m2.28 3.7-.3.16a.67.67 0 0 0-.34.58v8.73l.01.04.02.07.01.04.03.06.02.04.02.03.04.06.05.05.04.04.06.04.06.04.08.04.08.02h.05l.07.02h.11l.04-.01.07-.02.03-.01.07-.03.22-.12a5.33 5.33 0 0 1 5.15.1.67.67 0 0 0 .66 0 5.33 5.33 0 0 1 5.33 0 .67.67 0 0 0 1-.58V4.36a.67.67 0 0 0-.34-.5l-.3-.17v7.78a.63.63 0 0 1-.87.59 4.9 4.9 0 0 0-4.35.35l-.65.39a.29.29 0 0 1-.15.04.29.29 0 0 1-.16-.04l-.65-.4a4.9 4.9 0 0 0-4.34-.34.63.63 0 0 1-.87-.59V3.7Z\" fill=\"currentColor\" class=\"dark:opacity-40\"></path><path fill-rule=\"evenodd\" clip-rule=\"evenodd\" d=\"M8 3.1a5.99 5.99 0 0 0-5.3-.43.66.66 0 0 0-.42.62v8.18c0 .45.46.76.87.59a4.9 4.9 0 0 1 4.34.35l.65.39c.05.03.1.04.16.04.05 0 .1-.01.15-.04l.65-.4a4.9 4.9 0 0 1 4.35-.34.63.63 0 0 0 .86-.59V3.3a.67.67 0 0 0-.41-.62 5.99 5.99 0 0 0-5.3.43l-.3.17L8 3.1Zm.73 1.87a.43.43 0 1 0-.86 0v5.48a.43.43 0 0 0 .86 0V4.97Z\" fill=\"currentColor\" class=\"opacity-40 dark:opacity-100\"></path><path d=\"M8.73 4.97a.43.43 0 1 0-.86 0v5.48a.43.43 0 1 0 .86 0V4.96Z\" fill=\"currentColor\" class=\"dark:opacity-40\"></path></svg> Docs </a> </li><li class=\"hover:text-black dark:hover:text-white max-2xl:hidden\"><a class=\"group flex items-center px-2 py-0.5 dark:text-gray-300 dark:hover:text-gray-100\" href=\"/enterprise\"><svg class=\"mr-1.5 text-gray-400 group-hover:text-black dark:group-hover:text-white\" xmlns=\"http://www.w3.org/2000/svg\" fill=\"none\" aria-hidden=\"true\" focusable=\"false\" role=\"img\" width=\"1em\" height=\"1em\" preserveAspectRatio=\"xMidYMid meet\" viewBox=\"0 0 12 12\"><path fill-rule=\"evenodd\" clip-rule=\"evenodd\" d=\"M4.9 1.35a3.16 3.16 0 0 0-2.8 2.07L.37 8.58C0 9.71.7 10.65 1.86 10.65H7.3a3.2 3.2 0 0 0 2.84-2.07l1.67-5.16c.36-1.13-.3-2.07-1.46-2.07H4.91Zm.4 2.07L3.57 8.47h3.57l.36-1.12H5.4l.28-.91h1.75l.4-1.1H6.07l.3-.83h2l.36-1.1H5.27h.04Z\" fill=\"currentColor\"></path></svg> Enterprise </a> </li> <li data-svelte-h=\"svelte-1gnwgit\"><a class=\"group flex items-center px-2 py-0.5 dark:text-gray-300 dark:hover:text-gray-100\" href=\"/pricing\">Pricing</a></li> <li><div class=\"relative group\"> <button class=\"px-2 py-0.5 hover:text-gray-500 dark:hover:text-gray-600 flex items-center \" type=\"button\"> <svg class=\" text-gray-500 w-5 group-hover:text-gray-400 dark:text-gray-300 dark:group-hover:text-gray-100\" xmlns=\"http://www.w3.org/2000/svg\" xmlns:xlink=\"http://www.w3.org/1999/xlink\" aria-hidden=\"true\" focusable=\"false\" role=\"img\" width=\"1em\" height=\"1em\" viewBox=\"0 0 32 18\" preserveAspectRatio=\"xMidYMid meet\"><path fill-rule=\"evenodd\" clip-rule=\"evenodd\" d=\"M14.4504 3.30221C14.4504 2.836 14.8284 2.45807 15.2946 2.45807H28.4933C28.9595 2.45807 29.3374 2.836 29.3374 3.30221C29.3374 3.76842 28.9595 4.14635 28.4933 4.14635H15.2946C14.8284 4.14635 14.4504 3.76842 14.4504 3.30221Z\" fill=\"currentColor\"></path><path fill-rule=\"evenodd\" clip-rule=\"evenodd\" d=\"M14.4504 9.00002C14.4504 8.53382 14.8284 8.15588 15.2946 8.15588H28.4933C28.9595 8.15588 29.3374 8.53382 29.3374 9.00002C29.3374 9.46623 28.9595 9.84417 28.4933 9.84417H15.2946C14.8284 9.84417 14.4504 9.46623 14.4504 9.00002Z\" fill=\"currentColor\"></path><path fill-rule=\"evenodd\" clip-rule=\"evenodd\" d=\"M14.4504 14.6978C14.4504 14.2316 14.8284 13.8537 15.2946 13.8537H28.4933C28.9595 13.8537 29.3374 14.2316 29.3374 14.6978C29.3374 15.164 28.9595 15.542 28.4933 15.542H15.2946C14.8284 15.542 14.4504 15.164 14.4504 14.6978Z\" fill=\"currentColor\"></path><path fill-rule=\"evenodd\" clip-rule=\"evenodd\" d=\"M1.94549 6.87377C2.27514 6.54411 2.80962 6.54411 3.13928 6.87377L6.23458 9.96907L9.32988 6.87377C9.65954 6.54411 10.194 6.54411 10.5237 6.87377C10.8533 7.20343 10.8533 7.73791 10.5237 8.06756L6.23458 12.3567L1.94549 8.06756C1.61583 7.73791 1.61583 7.20343 1.94549 6.87377Z\" fill=\"currentColor\"></path></svg>  </button>   </div></li> <li data-svelte-h=\"svelte-vattrg\"><hr class=\"h-5 w-0.5 border-none bg-gray-100 dark:bg-gray-800\"></li> <li data-svelte-h=\"svelte-8rorfs\"><a class=\"block cursor-pointer whitespace-nowrap px-2 py-0.5 hover:text-gray-500 dark:text-gray-300 dark:hover:text-gray-100\" href=\"/login\">Log In</a></li> <li data-svelte-h=\"svelte-3jq805\"><a class=\"whitespace-nowrap rounded-full border border-transparent bg-gray-900 px-3 py-1 leading-none text-white hover:border-black hover:bg-white hover:text-black\" href=\"/join\">Sign Up</a></li></ul></nav></div></header></div>    <div class=\"SVELTE_HYDRATER contents\" data-target=\"SSOBanner\" data-props=\"{}\"></div>  <main class=\"flex flex-1 flex-col\"> <div class=\"SVELTE_HYDRATER contents\" data-target=\"ModelHeader\" data-props=\"{&quot;activeTab&quot;:&quot;modelCard&quot;,&quot;author&quot;:{&quot;_id&quot;:&quot;65aada1a23a4f1b4ecd41fa8&quot;,&quot;avatarUrl&quot;:&quot;https://cdn-avatars.huggingface.co/v1/production/uploads/64c71c1997019db5ddefba6a/HHWmIZNih8LgCqYb89hW-.png&quot;,&quot;fullname&quot;:&quot;Sego Lily Labs&quot;,&quot;name&quot;:&quot;segolilylabs&quot;,&quot;type&quot;:&quot;org&quot;,&quot;isHf&quot;:false,&quot;isHfAdmin&quot;:false,&quot;isMod&quot;:false,&quot;followerCount&quot;:55,&quot;isUserFollowing&quot;:false},&quot;canReadRepoSettings&quot;:false,&quot;canWriteRepoContent&quot;:false,&quot;canDisable&quot;:false,&quot;model&quot;:{&quot;author&quot;:&quot;segolilylabs&quot;,&quot;cardData&quot;:{&quot;license&quot;:&quot;apache-2.0&quot;,&quot;base_model&quot;:&quot;mistralai/Mistral-7B-Instruct-v0.2&quot;,&quot;language&quot;:[&quot;en&quot;],&quot;tags&quot;:[&quot;cybersecurity&quot;,&quot;cyber security&quot;,&quot;hacking&quot;,&quot;mistral&quot;,&quot;instruct&quot;,&quot;finetune&quot;]},&quot;cardExists&quot;:true,&quot;config&quot;:{&quot;architectures&quot;:[&quot;MistralForCausalLM&quot;],&quot;model_type&quot;:&quot;mistral&quot;,&quot;tokenizer_config&quot;:{&quot;bos_token&quot;:&quot;&lt;s>&quot;,&quot;chat_template&quot;:&quot;{{ bos_token }}{% for message in messages %}{% if (message['role'] == 'user') != (loop.index0 % 2 == 0) %}{{ raise_exception('Conversation roles must alternate user/assistant/user/assistant/...') }}{% endif %}{% if message['role'] == 'user' %}{{ '[INST] ' + message['content'] + ' [/INST]' }}{% elif message['role'] == 'assistant' %}{{ message['content'] + eos_token}}{% else %}{{ raise_exception('Only user and assistant roles are supported!') }}{% endif %}{% endfor %}&quot;,&quot;eos_token&quot;:&quot;&lt;/s>&quot;,&quot;pad_token&quot;:&quot;&lt;/s>&quot;,&quot;unk_token&quot;:&quot;&lt;unk>&quot;,&quot;use_default_system_prompt&quot;:false}},&quot;createdAt&quot;:&quot;2024-01-11T22:46:37.000Z&quot;,&quot;discussionsDisabled&quot;:false,&quot;discussionsSorting&quot;:&quot;recently-created&quot;,&quot;downloads&quot;:491,&quot;downloadsAllTime&quot;:21449,&quot;id&quot;:&quot;segolilylabs/Lily-Cybersecurity-7B-v0.2&quot;,&quot;isLikedByUser&quot;:false,&quot;availableInferenceProviders&quot;:[],&quot;showHuggingChatEntry&quot;:false,&quot;inference&quot;:&quot;&quot;,&quot;lastModified&quot;:&quot;2024-01-22T21:46:18.000Z&quot;,&quot;likes&quot;:133,&quot;pipeline_tag&quot;:&quot;text-generation&quot;,&quot;library_name&quot;:&quot;transformers&quot;,&quot;librariesOther&quot;:[],&quot;trackDownloads&quot;:true,&quot;model-index&quot;:null,&quot;private&quot;:false,&quot;repoType&quot;:&quot;model&quot;,&quot;gated&quot;:false,&quot;tags&quot;:[&quot;transformers&quot;,&quot;safetensors&quot;,&quot;mistral&quot;,&quot;text-generation&quot;,&quot;cybersecurity&quot;,&quot;cyber security&quot;,&quot;hacking&quot;,&quot;instruct&quot;,&quot;finetune&quot;,&quot;conversational&quot;,&quot;en&quot;,&quot;base_model:mistralai/Mistral-7B-Instruct-v0.2&quot;,&quot;base_model:finetune:mistralai/Mistral-7B-Instruct-v0.2&quot;,&quot;license:apache-2.0&quot;,&quot;text-generation-inference&quot;,&quot;endpoints_compatible&quot;,&quot;deploy:azure&quot;,&quot;region:us&quot;],&quot;tag_objs&quot;:[{&quot;id&quot;:&quot;text-generation&quot;,&quot;label&quot;:&quot;Text Generation&quot;,&quot;type&quot;:&quot;pipeline_tag&quot;,&quot;subType&quot;:&quot;nlp&quot;},{&quot;id&quot;:&quot;transformers&quot;,&quot;label&quot;:&quot;Transformers&quot;,&quot;type&quot;:&quot;library&quot;},{&quot;id&quot;:&quot;safetensors&quot;,&quot;label&quot;:&quot;Safetensors&quot;,&quot;type&quot;:&quot;library&quot;},{&quot;id&quot;:&quot;en&quot;,&quot;label&quot;:&quot;English&quot;,&quot;type&quot;:&quot;language&quot;},{&quot;id&quot;:&quot;mistral&quot;,&quot;label&quot;:&quot;mistral&quot;,&quot;type&quot;:&quot;other&quot;,&quot;clickable&quot;:true},{&quot;id&quot;:&quot;cybersecurity&quot;,&quot;label&quot;:&quot;cybersecurity&quot;,&quot;type&quot;:&quot;other&quot;,&quot;clickable&quot;:true},{&quot;id&quot;:&quot;cyber security&quot;,&quot;label&quot;:&quot;cyber security&q",
  "text_excerpt": "const guestTheme = document.cookie.match(/theme=(\\w+)/)?.[1]; document.documentElement.classList.toggle('dark', guestTheme === 'dark' || ( (!guestTheme || guestTheme === 'system') && window.matchMedia('(prefers-color-scheme: dark)').matches)); segolilylabs/Lily-Cybersecurity-7B-v0.2 \u00b7 Hugging Face ((window.plausible = window.plausible || function () { (plausible.q = plausible.q || []).push(arguments); }), (plausible.init = plausible.init || function (i) { plausible.o = i || {}; })); plausible.init({ customProperties: { loggedIn: \"false\", }, endpoint: \"/api/event\", }); window.hubConfig = {\"features\":{\"signupDisabled\":false},\"sshGitUrl\":\"git@hf.co\",\"moonHttpUrl\":\"https:\\/\\/huggingface.co\",\"captchaApiKey\":\"bd5f2066-93dc-4bdd-a64b-a24646ca3859\",\"datasetViewerPublicUrl\":\"https:\\/\\/datasets-server.huggingface.co\",\"stripePublicKey\":\"pk_live_x2tdjFXBCvXo2FFmMybezpeM00J6gPCAAc\",\"environment\":\"production\",\"userAgent\":\"HuggingFace (production)\",\"spacesIframeDomain\":\"hf.space\",\"spacesApiUrl\":\"https:\\/\\/api.hf.space\",\"logoDev\":{\"apiUrl\":\"https:\\/\\/img.logo.dev\\/\",\"apiKey\":\"pk_UHS2HZOeRnaSOdDp7jbd5w\"}}; window.requestId = \"Root=1-69b3acd3-63d253ed0c6d5901783917be\"; window.featureFlags = {}; Hugging Face Models Datasets Spaces Buckets new Docs Enterprise Pricing Log In Sign Up &quot;,&quot;chat_template&quot;:&quot;{{ bos_token }}{% for message in messages %}{% if (message['role'] == 'user') != (loop.index0 % 2 == 0) %}{{ raise_exception('Conversation roles must alternate user/assistant/user/assistant/...') }}{% endif %}{% if message['role'] == 'user' %}{{ '[INST] ' + message['content'] + ' [/INST]' }}{% elif message['role'] == 'assistant' %}{{ message['content'] + eos_token}}{% else %}{{ raise_exception('Only user and assistant roles are supported!') }}{% endif %}{% endfor %}&quot;,&quot;eos_token&quot;:&quot;&lt;/s>&quot;,&quot;pad_token&quot;:&quot;&lt;/s>&quot;,&quot;unk_token&quot;:&quot;&lt;unk>&quot;,&quot;use_default_system_prompt&quot;:false}},&quot;createdAt&quot;:&quot;2024-01-11T22:46:37.000Z&quot;,&quot;discussionsDisabled&quot;:false,&quot;discussionsSorting&quot;:&quot;recently-created&quot;,&quot;downloads&quot;:491,&quot;downloadsAllTime&quot;:21449,&quot;id&quot;:&quot;segolilylabs/Lily-Cybersecurity-7B-v0.2&quot;,&quot;isLikedByUser&quot;:false,&quot;availableInferenceProviders&quot;:[],&quot;showHuggingChatEntry&quot;:false,&quot;inference&quot;:&quot;&quot;,&quot;lastModified&quot;:&quot;2024-01-22T21:46:18.000Z&quot;,&quot;likes&quot;:133,&quot;pipeline_tag&quot;:&quot;text-generation&quot;,&quot;library_name&quot;:&quot;transformers&quot;,&quot;librariesOther&quot;:[],&quot;trackDownloads&quot;:true,&quot;model-index&quot;:null,&quot;private&quot;:false,&quot;repoType&quot;:&quot;model&quot;,&quot;gated&quot;:false,&quot;tags&quot;:[&quot;transformers&quot;,&quot;safetensors&quot;,&quot;mistral&quot;,&quot;text-generation&quot;,&quot;cybersecurity&quot;,&quot;cyber security&quot;,&quot;hacking&quot;,&quot;instruct&quot;,&quot;finetune&quot;,&quot;conversational&quot;,&quot;en&quot;,&quot;base_model:mistralai/Mistral-7B-Instruct-v0.2&quot;,&quot;base_model:finetune:mistralai/Mistral-7B-Instruct-v0.2&quot;,&quot;license:apache-2.0&quot;,&quot;text-generation-inference&quot;,&quot;endpoints_compatible&quot;,&quot;deploy:azure&quot;,&quot;region:us&quot;],&quot;tag_objs&quot;:[{&quot;id&quot;:&quot;text-generation&quot;,&quot;label&quot;:&quot;Text Generation&quot;,&quot;type&quot;:&quot;pipeline_tag&quot;,&quot;subType&quot;:&quot;nlp&quot;},{&quot;id&quot;:&quot;transformers&quot;,&quot;label&quot;:&quot;Transformers&quot;,&quot;type&quot;:&quot;library&quot;},{&quot;id&quot;:&quot;safetensors&quot;,&quot;label&quot;:&quot;Safetensors&quot;,&quot;type&quot;:&quot;library&quot;},{&quot;id&quot;:&quot;en&quot;,&quot;label&quot;:&quot;English&quot;,&quot;type&quot;:&quot;language&quot;},{&quot;id&quot;:&quot;mistral&quot;,&quot;label&quot;:&quot;mistral&quot;,&quot;type&quot;:&quot;other&quot;,&quot;clickable&quot;:true},{&quot;id&quot;:&quot;cybersecurity&quot;,&quot;label&quot;:&quot;cybersecurity&quot;,&quot;type&quot;:&quot;other&quot;,&quot;clickable&quot;:true},{&quot;id&quot;:&quot;cyber security&quot;,&quot;label&quot;:&quot;cyber security&q",
  "truncated": true,
  "insecure_tls_retry_used": false,
  "timestamp": "2026-03-13T06:21:07.600540+00:00"
}
scrape_page

Input:
{
  "url": "https://huggingface.co/CyberNative/CyberBase-13b",
  "max_chars": 20000
}
Result:
{
  "url": "https://huggingface.co/CyberNative/CyberBase-13b",
  "final_url": "https://huggingface.co/CyberNative/CyberBase-13b",
  "status_code": 200,
  "content_type": "text/html; charset=utf-8",
  "title": "CyberNative/CyberBase-13b \u00b7 Hugging Face",
  "html_char_count": 129944,
  "html": "<!doctype html>\n<html class=\"\">\n\t<head>\n\t\t<meta charset=\"utf-8\" />\n\n\t\t<meta name=\"viewport\" content=\"width=device-width, initial-scale=1.0, user-scalable=no\" />\n\n\t\t<meta name=\"description\" content=\"We\u2019re on a journey to advance and democratize artificial intelligence through open source and open science.\" />\n\n\t\t<meta property=\"fb:app_id\" content=\"1321688464574422\" />\n\n\t\t<meta name=\"twitter:card\" content=\"summary_large_image\" />\n\n\t\t<meta name=\"twitter:site\" content=\"@huggingface\" />\n\n\t\t<meta name=\"twitter:image\" content=\"https://cdn-thumbnails.huggingface.co/social-thumbnails/models/CyberNative/CyberBase-13b.png\" />\n\n\t\t<meta property=\"og:title\" content=\"CyberNative/CyberBase-13b \u00b7 Hugging Face\" />\n\n\t\t<meta property=\"og:description\" content=\"We\u2019re on a journey to advance and democratize artificial intelligence through open source and open science.\" />\n\n\t\t<meta property=\"og:type\" content=\"website\" />\n\n\t\t<meta property=\"og:url\" content=\"https://huggingface.co/CyberNative/CyberBase-13b\" />\n\n\t\t<meta property=\"og:image\" content=\"https://cdn-thumbnails.huggingface.co/social-thumbnails/models/CyberNative/CyberBase-13b.png\" />\n\n\t\t<link rel=\"stylesheet\" href=\"/front/build/kube-1114502/style.css\" />\n\n\t\t<link rel=\"preconnect\" href=\"https://fonts.gstatic.com\" />\n\n\t\t<link\n\t\t\thref=\"https://fonts.googleapis.com/css2?family=Source+Sans+Pro:ital,wght@0,200;0,300;0,400;0,600;0,700;1,200;1,300;1,400;1,600;1,700&display=swap\"\n\t\t\trel=\"stylesheet\"\n\t\t/>\n\n\t\t<link\n\t\t\thref=\"https://fonts.googleapis.com/css2?family=IBM+Plex+Mono:wght@400;600;700&display=swap\"\n\t\t\trel=\"stylesheet\"\n\t\t/>\n\n\t\t<link\n\t\t\trel=\"preload\"\n\t\t\thref=\"https://cdnjs.cloudflare.com/ajax/libs/KaTeX/0.12.0/katex.min.css\"\n\t\t\tas=\"style\"\n\t\t\tonload=\"\n\t\t\t\tthis.onload = null;\n\t\t\t\tthis.rel = 'stylesheet';\n\t\t\t\"\n\t\t/>\n\n\t\t<noscript>\n\t\t\t<link rel=\"stylesheet\" href=\"https://cdnjs.cloudflare.com/ajax/libs/KaTeX/0.12.0/katex.min.css\" />\n\t\t</noscript>\n\t\t<script>const guestTheme = document.cookie.match(/theme=(\\w+)/)?.[1]; document.documentElement.classList.toggle('dark', guestTheme === 'dark' || ( (!guestTheme || guestTheme === 'system') && window.matchMedia('(prefers-color-scheme: dark)').matches));</script>\n<link rel=\"canonical\" href=\"https://huggingface.co/CyberNative/CyberBase-13b\">  \n\t\t<title>CyberNative/CyberBase-13b \u00b7 Hugging Face</title>\n\n\t\t<script defer src=\"/js/script.js\"></script>\n\n\t\t<script>\n\t\t\t((window.plausible =\n\t\t\t\twindow.plausible\n\t\t\t\t|| function () {\n\t\t\t\t\t(plausible.q = plausible.q || []).push(arguments);\n\t\t\t\t}),\n\t\t\t\t(plausible.init =\n\t\t\t\t\tplausible.init\n\t\t\t\t\t|| function (i) {\n\t\t\t\t\t\tplausible.o = i || {};\n\t\t\t\t\t}));\n\t\t\tplausible.init({\n\t\t\t\tcustomProperties: {\n\t\t\t\t\tloggedIn: \"false\",\n\t\t\t\t},\n\t\t\t\tendpoint: \"/api/event\",\n\t\t\t});\n\t\t</script>\n\n\t\t<script>\n\t\t\twindow.hubConfig = {\"features\":{\"signupDisabled\":false},\"sshGitUrl\":\"git@hf.co\",\"moonHttpUrl\":\"https:\\/\\/huggingface.co\",\"captchaApiKey\":\"bd5f2066-93dc-4bdd-a64b-a24646ca3859\",\"datasetViewerPublicUrl\":\"https:\\/\\/datasets-server.huggingface.co\",\"stripePublicKey\":\"pk_live_x2tdjFXBCvXo2FFmMybezpeM00J6gPCAAc\",\"environment\":\"production\",\"userAgent\":\"HuggingFace (production)\",\"spacesIframeDomain\":\"hf.space\",\"spacesApiUrl\":\"https:\\/\\/api.hf.space\",\"logoDev\":{\"apiUrl\":\"https:\\/\\/img.logo.dev\\/\",\"apiKey\":\"pk_UHS2HZOeRnaSOdDp7jbd5w\"}};\n\t\t\twindow.requestId = \"Root=1-69b3acd3-1b4bb1020891dc3176ee0f4c\";\n\t\t\twindow.featureFlags = {};\n\t\t</script>\n\t\t<script type=\"text/javascript\" src=\"https://de5282c3ca0c.edge.sdk.awswaf.com/de5282c3ca0c/526cf06acb0d/challenge.js\" defer></script> \n\t</head>\n\t<body class=\"flex flex-col min-h-dvh bg-white dark:bg-gray-950 text-black ModelPage\">\n\t\t<div class=\"flex min-h-dvh flex-col\"><div class=\"SVELTE_HYDRATER contents\" data-target=\"DeviceProvider\" data-props=\"{}\"></div> <div class=\"SVELTE_HYDRATER contents\" data-target=\"SystemThemeMonitor\" data-props=\"{&quot;isLoggedIn&quot;:false}\"></div> <div class=\"SVELTE_HYDRATER contents\" data-target=\"MainHeader\" data-props=\"{&quot;classNames&quot;:&quot;&quot;,&quot;isWide&quot;:false,&quot;isZh&quot;:false,&quot;isPro&quot;:false}\"><header class=\"border-b border-gray-100 \"><div class=\"w-full px-4 container flex h-16 items-center\"><div class=\"flex flex-1 items-center\"><a class=\"mr-5 flex flex-none items-center lg:mr-6\" href=\"/\" data-svelte-h=\"svelte-1otezr5\"><img alt=\"Hugging Face's logo\" class=\"w-7 md:mr-2\" src=\"/front/assets/huggingface_logo-noborder.svg\"> <span class=\"hidden whitespace-nowrap text-lg font-bold md:block\">Hugging Face</span></a> <div class=\"relative flex-1 lg:max-w-sm mr-2 sm:mr-4 md:mr-3 xl:mr-6\"><input autocomplete=\"off\" class=\"w-full dark:bg-gray-950 pl-8 form-input-alt h-9 pr-3 focus:shadow-xl \" name=\"\" placeholder=\"Search models, datasets, users...\"   spellcheck=\"false\" type=\"text\" value=\"\"> <svg class=\"absolute left-2.5 text-gray-400 top-1/2 transform -translate-y-1/2\" xmlns=\"http://www.w3.org/2000/svg\" xmlns:xlink=\"http://www.w3.org/1999/xlink\" aria-hidden=\"true\" focusable=\"false\" role=\"img\" width=\"1em\" height=\"1em\" preserveAspectRatio=\"xMidYMid meet\" viewBox=\"0 0 32 32\"><path d=\"M30 28.59L22.45 21A11 11 0 1 0 21 22.45L28.59 30zM5 14a9 9 0 1 1 9 9a9 9 0 0 1-9-9z\" fill=\"currentColor\"></path></svg> </div> <div class=\"flex flex-none items-center justify-center p-0.5 place-self-stretch lg:hidden\"><button class=\"relative z-40 flex h-6 w-8 items-center justify-center\" type=\"button\"><svg width=\"1em\" height=\"1em\" viewBox=\"0 0 10 10\" class=\"text-xl\" xmlns=\"http://www.w3.org/2000/svg\" xmlns:xlink=\"http://www.w3.org/1999/xlink\" aria-hidden=\"true\" focusable=\"false\" role=\"img\" preserveAspectRatio=\"xMidYMid meet\" fill=\"currentColor\"><path fill-rule=\"evenodd\" clip-rule=\"evenodd\" d=\"M1.65039 2.9999C1.65039 2.8066 1.80709 2.6499 2.00039 2.6499H8.00039C8.19369 2.6499 8.35039 2.8066 8.35039 2.9999C8.35039 3.1932 8.19369 3.3499 8.00039 3.3499H2.00039C1.80709 3.3499 1.65039 3.1932 1.65039 2.9999ZM1.65039 4.9999C1.65039 4.8066 1.80709 4.6499 2.00039 4.6499H8.00039C8.19369 4.6499 8.35039 4.8066 8.35039 4.9999C8.35039 5.1932 8.19369 5.3499 8.00039 5.3499H2.00039C1.80709 5.3499 1.65039 5.1932 1.65039 4.9999ZM2.00039 6.6499C1.80709 6.6499 1.65039 6.8066 1.65039 6.9999C1.65039 7.1932 1.80709 7.3499 2.00039 7.3499H8.00039C8.19369 7.3499 8.35039 7.1932 8.35039 6.9999C8.35039 6.8066 8.19369 6.6499 8.00039 6.6499H2.00039Z\"></path></svg> </button> </div></div> <nav aria-label=\"Main\" class=\"ml-auto hidden lg:block\"><ul class=\"flex items-center gap-x-1 2xl:gap-x-2\"><li class=\"hover:text-indigo-700\"><a class=\"group flex items-center px-2 py-0.5 dark:text-gray-300 dark:hover:text-gray-100\" href=\"/models\"><svg class=\"mr-1.5 text-gray-400 group-hover:text-indigo-500\" style=\"\" xmlns=\"http://www.w3.org/2000/svg\" xmlns:xlink=\"http://www.w3.org/1999/xlink\" aria-hidden=\"true\" focusable=\"false\" role=\"img\" width=\"1em\" height=\"1em\" preserveAspectRatio=\"xMidYMid meet\" viewBox=\"0 0 24 24\"><path class=\"uim-quaternary\" d=\"M20.23 7.24L12 12L3.77 7.24a1.98 1.98 0 0 1 .7-.71L11 2.76c.62-.35 1.38-.35 2 0l6.53 3.77c.29.173.531.418.7.71z\" opacity=\".25\" fill=\"currentColor\"></path><path class=\"uim-tertiary\" d=\"M12 12v9.5a2.09 2.09 0 0 1-.91-.21L4.5 17.48a2.003 2.003 0 0 1-1-1.73v-7.5a2.06 2.06 0 0 1 .27-1.01L12 12z\" opacity=\".5\" fill=\"currentColor\"></path><path class=\"uim-primary\" d=\"M20.5 8.25v7.5a2.003 2.003 0 0 1-1 1.73l-6.62 3.82c-.275.13-.576.198-.88.2V12l8.23-4.76c.175.308.268.656.27 1.01z\" fill=\"currentColor\"></path></svg> Models </a> </li><li class=\"hover:text-red-700\"><a class=\"group flex items-center px-2 py-0.5 dark:text-gray-300 dark:hover:text-gray-100\" href=\"/datasets\"><svg class=\"mr-1.5 text-gray-400 group-hover:text-red-500\" style=\"\" xmlns=\"http://www.w3.org/2000/svg\" xmlns:xlink=\"http://www.w3.org/1999/xlink\" aria-hidden=\"true\" focusable=\"false\" role=\"img\" width=\"1em\" height=\"1em\" preserveAspectRatio=\"xMidYMid meet\" viewBox=\"0 0 25 25\"><ellipse cx=\"12.5\" cy=\"5\" fill=\"currentColor\" fill-opacity=\"0.25\" rx=\"7.5\" ry=\"2\"></ellipse><path d=\"M12.5 15C16.6421 15 20 14.1046 20 13V20C20 21.1046 16.6421 22 12.5 22C8.35786 22 5 21.1046 5 20V13C5 14.1046 8.35786 15 12.5 15Z\" fill=\"currentColor\" opacity=\"0.5\"></path><path d=\"M12.5 7C16.6421 7 20 6.10457 20 5V11.5C20 12.6046 16.6421 13.5 12.5 13.5C8.35786 13.5 5 12.6046 5 11.5V5C5 6.10457 8.35786 7 12.5 7Z\" fill=\"currentColor\" opacity=\"0.5\"></path><path d=\"M5.23628 12C5.08204 12.1598 5 12.8273 5 13C5 14.1046 8.35786 15 12.5 15C16.6421 15 20 14.1046 20 13C20 12.8273 19.918 12.1598 19.7637 12C18.9311 12.8626 15.9947 13.5 12.5 13.5C9.0053 13.5 6.06886 12.8626 5.23628 12Z\" fill=\"currentColor\"></path></svg> Datasets </a> </li><li class=\"hover:text-blue-700\"><a class=\"group flex items-center px-2 py-0.5 dark:text-gray-300 dark:hover:text-gray-100\" href=\"/spaces\"><svg class=\"mr-1.5 text-gray-400 group-hover:text-blue-500\" xmlns=\"http://www.w3.org/2000/svg\" xmlns:xlink=\"http://www.w3.org/1999/xlink\" aria-hidden=\"true\" focusable=\"false\" role=\"img\" width=\"1em\" height=\"1em\" viewBox=\"0 0 25 25\"><path opacity=\".5\" d=\"M6.016 14.674v4.31h4.31v-4.31h-4.31ZM14.674 14.674v4.31h4.31v-4.31h-4.31ZM6.016 6.016v4.31h4.31v-4.31h-4.31Z\" fill=\"currentColor\"></path><path opacity=\".75\" fill-rule=\"evenodd\" clip-rule=\"evenodd\" d=\"M3 4.914C3 3.857 3.857 3 4.914 3h6.514c.884 0 1.628.6 1.848 1.414a5.171 5.171 0 0 1 7.31 7.31c.815.22 1.414.964 1.414 1.848v6.514A1.914 1.914 0 0 1 20.086 22H4.914A1.914 1.914 0 0 1 3 20.086V4.914Zm3.016 1.102v4.31h4.31v-4.31h-4.31Zm0 12.968v-4.31h4.31v4.31h-4.31Zm8.658 0v-4.31h4.31v4.31h-4.31Zm0-10.813a2.155 2.155 0 1 1 4.31 0 2.155 2.155 0 0 1-4.31 0Z\" fill=\"currentColor\"></path><path opacity=\".25\" d=\"M16.829 6.016a2.155 2.155 0 1 0 0 4.31 2.155 2.155 0 0 0 0-4.31Z\" fill=\"currentColor\"></path></svg> Spaces </a> </li><li class=\"hover:text-blue-800 dark:text-blue-400 dark:hover:text-blue-300 max-xl:hidden\"><a class=\"group flex items-center px-2 py-0.5 dark:text-gray-300 dark:hover:text-gray-100\" href=\"/storage\"><svg class=\"mr-1.5 text-gray-400 text-blue-600! dark:text-blue-500!\" xmlns=\"http://www.w3.org/2000/svg\" aria-hidden=\"true\" focusable=\"false\" role=\"img\" width=\"1em\" height=\"1em\" preserveAspectRatio=\"xMidYMid meet\" viewBox=\"0 0 48 48\" fill=\"none\"><path opacity=\"0.25\" d=\"M36 4H12C7.58172 4 4 7.58172 4 12V36C4 40.4183 7.58172 44 12 44H36C40.4183 44 44 40.4183 44 36V12C44 7.58172 40.4183 4 36 4Z\" fill=\"currentColor\"></path><path opacity=\"0.5\" d=\"M31 11H17C13.6863 11 11 13.6863 11 17V31C11 34.3137 13.6863 37 17 37H31C34.3137 37 37 34.3137 37 31V17C37 13.6863 34.3137 11 31 11Z\" fill=\"currentColor\"></path><path d=\"M27 18H21C19.3431 18 18 19.3431 18 21V27C18 28.6569 19.3431 30 21 30H27C28.6569 30 30 28.6569 30 27V21C30 19.3431 28.6569 18 27 18Z\" fill=\"currentColor\"></path></svg> Buckets <span class=\"ml-1.5 translate-y-px rounded bg-blue-600/15 px-1 py-px text-[.65rem] font-bold uppercase leading-tight text-blue-600 dark:bg-blue-500/20 dark:text-blue-300\" data-svelte-h=\"svelte-qvhwyw\">new</span></a> </li><li class=\"hover:text-yellow-700\"><a class=\"group flex items-center px-2 py-0.5 dark:text-gray-300 dark:hover:text-gray-100\" href=\"/docs\"><svg xmlns=\"http://www.w3.org/2000/svg\" xmlns:xlink=\"http://www.w3.org/1999/xlink\" aria-hidden=\"true\" role=\"img\" class=\"mr-1.5 text-gray-400 group-hover:text-yellow-500\" width=\"1em\" height=\"1em\" preserveAspectRatio=\"xMidYMid meet\" viewBox=\"0 0 16 16\"><path d=\"m2.28 3.7-.3.16a.67.67 0 0 0-.34.58v8.73l.01.04.02.07.01.04.03.06.02.04.02.03.04.06.05.05.04.04.06.04.06.04.08.04.08.02h.05l.07.02h.11l.04-.01.07-.02.03-.01.07-.03.22-.12a5.33 5.33 0 0 1 5.15.1.67.67 0 0 0 .66 0 5.33 5.33 0 0 1 5.33 0 .67.67 0 0 0 1-.58V4.36a.67.67 0 0 0-.34-.5l-.3-.17v7.78a.63.63 0 0 1-.87.59 4.9 4.9 0 0 0-4.35.35l-.65.39a.29.29 0 0 1-.15.04.29.29 0 0 1-.16-.04l-.65-.4a4.9 4.9 0 0 0-4.34-.34.63.63 0 0 1-.87-.59V3.7Z\" fill=\"currentColor\" class=\"dark:opacity-40\"></path><path fill-rule=\"evenodd\" clip-rule=\"evenodd\" d=\"M8 3.1a5.99 5.99 0 0 0-5.3-.43.66.66 0 0 0-.42.62v8.18c0 .45.46.76.87.59a4.9 4.9 0 0 1 4.34.35l.65.39c.05.03.1.04.16.04.05 0 .1-.01.15-.04l.65-.4a4.9 4.9 0 0 1 4.35-.34.63.63 0 0 0 .86-.59V3.3a.67.67 0 0 0-.41-.62 5.99 5.99 0 0 0-5.3.43l-.3.17L8 3.1Zm.73 1.87a.43.43 0 1 0-.86 0v5.48a.43.43 0 0 0 .86 0V4.97Z\" fill=\"currentColor\" class=\"opacity-40 dark:opacity-100\"></path><path d=\"M8.73 4.97a.43.43 0 1 0-.86 0v5.48a.43.43 0 1 0 .86 0V4.96Z\" fill=\"currentColor\" class=\"dark:opacity-40\"></path></svg> Docs </a> </li><li class=\"hover:text-black dark:hover:text-white max-2xl:hidden\"><a class=\"group flex items-center px-2 py-0.5 dark:text-gray-300 dark:hover:text-gray-100\" href=\"/enterprise\"><svg class=\"mr-1.5 text-gray-400 group-hover:text-black dark:group-hover:text-white\" xmlns=\"http://www.w3.org/2000/svg\" fill=\"none\" aria-hidden=\"true\" focusable=\"false\" role=\"img\" width=\"1em\" height=\"1em\" preserveAspectRatio=\"xMidYMid meet\" viewBox=\"0 0 12 12\"><path fill-rule=\"evenodd\" clip-rule=\"evenodd\" d=\"M4.9 1.35a3.16 3.16 0 0 0-2.8 2.07L.37 8.58C0 9.71.7 10.65 1.86 10.65H7.3a3.2 3.2 0 0 0 2.84-2.07l1.67-5.16c.36-1.13-.3-2.07-1.46-2.07H4.91Zm.4 2.07L3.57 8.47h3.57l.36-1.12H5.4l.28-.91h1.75l.4-1.1H6.07l.3-.83h2l.36-1.1H5.27h.04Z\" fill=\"currentColor\"></path></svg> Enterprise </a> </li> <li data-svelte-h=\"svelte-1gnwgit\"><a class=\"group flex items-center px-2 py-0.5 dark:text-gray-300 dark:hover:text-gray-100\" href=\"/pricing\">Pricing</a></li> <li><div class=\"relative group\"> <button class=\"px-2 py-0.5 hover:text-gray-500 dark:hover:text-gray-600 flex items-center \" type=\"button\"> <svg class=\" text-gray-500 w-5 group-hover:text-gray-400 dark:text-gray-300 dark:group-hover:text-gray-100\" xmlns=\"http://www.w3.org/2000/svg\" xmlns:xlink=\"http://www.w3.org/1999/xlink\" aria-hidden=\"true\" focusable=\"false\" role=\"img\" width=\"1em\" height=\"1em\" viewBox=\"0 0 32 18\" preserveAspectRatio=\"xMidYMid meet\"><path fill-rule=\"evenodd\" clip-rule=\"evenodd\" d=\"M14.4504 3.30221C14.4504 2.836 14.8284 2.45807 15.2946 2.45807H28.4933C28.9595 2.45807 29.3374 2.836 29.3374 3.30221C29.3374 3.76842 28.9595 4.14635 28.4933 4.14635H15.2946C14.8284 4.14635 14.4504 3.76842 14.4504 3.30221Z\" fill=\"currentColor\"></path><path fill-rule=\"evenodd\" clip-rule=\"evenodd\" d=\"M14.4504 9.00002C14.4504 8.53382 14.8284 8.15588 15.2946 8.15588H28.4933C28.9595 8.15588 29.3374 8.53382 29.3374 9.00002C29.3374 9.46623 28.9595 9.84417 28.4933 9.84417H15.2946C14.8284 9.84417 14.4504 9.46623 14.4504 9.00002Z\" fill=\"currentColor\"></path><path fill-rule=\"evenodd\" clip-rule=\"evenodd\" d=\"M14.4504 14.6978C14.4504 14.2316 14.8284 13.8537 15.2946 13.8537H28.4933C28.9595 13.8537 29.3374 14.2316 29.3374 14.6978C29.3374 15.164 28.9595 15.542 28.4933 15.542H15.2946C14.8284 15.542 14.4504 15.164 14.4504 14.6978Z\" fill=\"currentColor\"></path><path fill-rule=\"evenodd\" clip-rule=\"evenodd\" d=\"M1.94549 6.87377C2.27514 6.54411 2.80962 6.54411 3.13928 6.87377L6.23458 9.96907L9.32988 6.87377C9.65954 6.54411 10.194 6.54411 10.5237 6.87377C10.8533 7.20343 10.8533 7.73791 10.5237 8.06756L6.23458 12.3567L1.94549 8.06756C1.61583 7.73791 1.61583 7.20343 1.94549 6.87377Z\" fill=\"currentColor\"></path></svg>  </button>   </div></li> <li data-svelte-h=\"svelte-vattrg\"><hr class=\"h-5 w-0.5 border-none bg-gray-100 dark:bg-gray-800\"></li> <li data-svelte-h=\"svelte-8rorfs\"><a class=\"block cursor-pointer whitespace-nowrap px-2 py-0.5 hover:text-gray-500 dark:text-gray-300 dark:hover:text-gray-100\" href=\"/login\">Log In</a></li> <li data-svelte-h=\"svelte-3jq805\"><a class=\"whitespace-nowrap rounded-full border border-transparent bg-gray-900 px-3 py-1 leading-none text-white hover:border-black hover:bg-white hover:text-black\" href=\"/join\">Sign Up</a></li></ul></nav></div></header></div>    <div class=\"SVELTE_HYDRATER contents\" data-target=\"SSOBanner\" data-props=\"{}\"></div>  <main class=\"flex flex-1 flex-col\"> <div class=\"SVELTE_HYDRATER contents\" data-target=\"ModelHeader\" data-props=\"{&quot;activeTab&quot;:&quot;modelCard&quot;,&quot;author&quot;:{&quot;_id&quot;:&quot;64a43122e3cf200cbf8a03b3&quot;,&quot;avatarUrl&quot;:&quot;https://cdn-avatars.huggingface.co/v1/production/uploads/64a43122e3cf200cbf8a03b3/xilplM2M8Sjn3jLGyvwma.jpeg&quot;,&quot;fullname&quot;:&quot;Byte&quot;,&quot;name&quot;:&quot;CyberNative&quot;,&quot;type&quot;:&quot;user&quot;,&quot;isPro&quot;:false,&quot;isHf&quot;:false,&quot;isHfAdmin&quot;:false,&quot;isMod&quot;:false,&quot;followerCount&quot;:35,&quot;isUserFollowing&quot;:false},&quot;canReadRepoSettings&quot;:false,&quot;canWriteRepoContent&quot;:false,&quot;canDisable&quot;:false,&quot;model&quot;:{&quot;author&quot;:&quot;CyberNative&quot;,&quot;cardData&quot;:{&quot;license&quot;:&quot;llama2&quot;,&quot;base_model&quot;:[&quot;lmsys/vicuna-13b-v1.5-16k&quot;]},&quot;cardExists&quot;:true,&quot;config&quot;:{&quot;architectures&quot;:[&quot;LlamaForCausalLM&quot;],&quot;model_type&quot;:&quot;llama&quot;,&quot;quantization_config&quot;:{&quot;load_in_4bit&quot;:false,&quot;load_in_8bit&quot;:true,&quot;quant_method&quot;:&quot;bitsandbytes&quot;},&quot;tokenizer_config&quot;:{&quot;bos_token&quot;:{&quot;__type&quot;:&quot;AddedToken&quot;,&quot;content&quot;:&quot;&lt;s>&quot;,&quot;lstrip&quot;:false,&quot;normalized&quot;:false,&quot;rstrip&quot;:false,&quot;single_word&quot;:false},&quot;eos_token&quot;:{&quot;__type&quot;:&quot;AddedToken&quot;,&quot;content&quot;:&quot;&lt;/s>&quot;,&quot;lstrip&quot;:false,&quot;normalized&quot;:false,&quot;rstrip&quot;:false,&quot;single_word&quot;:false},&quot;pad_token&quot;:null,&quot;unk_token&quot;:{&quot;__type&quot;:&quot;AddedToken&quot;,&quot;content&quot;:&quot;&lt;unk>&quot;,&quot;lstrip&quot;:false,&quot;normalized&quot;:false,&quot;rstrip&quot;:false,&quot;single_word&quot;:false},&quot;use_default_system_prompt&quot;:true}},&quot;createdAt&quot;:&quot;2023-08-18T00:24:52.000Z&quot;,&quot;discussionsDisabled&quot;:false,&quot;discussionsSorting&quot;:&quot;recently-created&quot;,&quot;downloads&quot;:4,&quot;downloadsAllTime&quot;:5467,&quot;id&quot;:&quot;CyberNative/CyberBase-13b&quot;,&quot;isLikedByUser&quot;:false,&quot;availableInferenceProviders&quot;:[],&quot;showHuggingChatEntry&quot;:false,&quot;inference&quot;:&quot;&quot;,&quot;lastModified&quot;:&quot;2026-01-07T21:14:15.000Z&quot;,&quot;likes&quot;:30,&quot;pipeline_tag&quot;:&quot;text-generation&quot;,&quot;library_name&quot;:&quot;transformers&quot;,&quot;librariesOther&quot;:[],&quot;trackDownloads&quot;:true,&quot;model-index&quot;:null,&quot;private&quot;:false,&quot;repoType&quot;:&quot;model&quot;,&quot;gated&quot;:false,&quot;tags&quot;:[&quot;transformers&quot;,&quot;pytorch&quot;,&quot;llama&quot;,&quot;text-generation&quot;,&quot;arxiv:2307.09288&quot;,&quot;arxiv:2306.05685&quot;,&quot;base_model:lmsys/vicuna-13b-v1.5-16k&quot;,&quot;base_model:quantized:lmsys/vicuna-13b-v1.5-16k&quot;,&quot;license:llama2&quot;,&quot;text-generation-inference&quot;,&quot;endpoints_compatible&quot;,&quot;8-bit&quot;,&quot;bitsandbytes&quot;,&quot;deploy:azure&quot;,&quot;region:us&quot;],&quot;tag_objs&quot;:[{&quot;id&quot;:&quot;text-generation&quot;,&quot;label&quot;:&quot;Text Generation&quot;,&quot;type&quot;:&quot;pipeline_tag&quot;,&quot;subType&quot;:&quot;nlp&quot;},{&quot;id&quot;:&quot;transformers&quot;,&quot;label&quot;:&quot;Transformers&quot;,&quot;type&quot;:&quot;library&quot;},{&quot;id&quot;:&quot;pytorch&quot;,&quot;label&quot;:&quot;PyTorch&quot;,&quot;type&quot;:&quot;library&quot;},{&quot;id&quot;:&quot;llama&quot;,&quot;label&quot;:&quot;llama&quot;,&quot;type&quot;:&quot;other&quot;,&quot;clickable&quot;:true},{&quot;id&quot;:&quot;base_model:lmsys/vicuna-13b-v1.5-16k&quot;,&quot;label&quot;:&quot;base_model:lmsys/vicuna-13b-v1.5-16k&quot;,&quot;type&quot;:&quot;other&quot;,&quot;clickable&quot;:true},{&quot;id&quot;:&quot;base_model:quantized:lmsys/vicuna-13b-v1.5-16k&quot;,&quot;label&quot;:&quot;base_model:quantized:lmsys/vicuna-13b-v1.5-16k&quot;,&quot;type&quot;:&quot;other&quot;,&quot;clickable&quot;:true},{&quot;id&quot;:&quot;text-generation-inference&quot;,&quot;label&quot;:&quot;text-generation-inference&quot;,&quot;type&quot;:&quot;other&quot;,&quot;clickable&quot;:true},{&quot;i",
  "text_excerpt": "const guestTheme = document.cookie.match(/theme=(\\w+)/)?.[1]; document.documentElement.classList.toggle('dark', guestTheme === 'dark' || ( (!guestTheme || guestTheme === 'system') && window.matchMedia('(prefers-color-scheme: dark)').matches)); CyberNative/CyberBase-13b \u00b7 Hugging Face ((window.plausible = window.plausible || function () { (plausible.q = plausible.q || []).push(arguments); }), (plausible.init = plausible.init || function (i) { plausible.o = i || {}; })); plausible.init({ customProperties: { loggedIn: \"false\", }, endpoint: \"/api/event\", }); window.hubConfig = {\"features\":{\"signupDisabled\":false},\"sshGitUrl\":\"git@hf.co\",\"moonHttpUrl\":\"https:\\/\\/huggingface.co\",\"captchaApiKey\":\"bd5f2066-93dc-4bdd-a64b-a24646ca3859\",\"datasetViewerPublicUrl\":\"https:\\/\\/datasets-server.huggingface.co\",\"stripePublicKey\":\"pk_live_x2tdjFXBCvXo2FFmMybezpeM00J6gPCAAc\",\"environment\":\"production\",\"userAgent\":\"HuggingFace (production)\",\"spacesIframeDomain\":\"hf.space\",\"spacesApiUrl\":\"https:\\/\\/api.hf.space\",\"logoDev\":{\"apiUrl\":\"https:\\/\\/img.logo.dev\\/\",\"apiKey\":\"pk_UHS2HZOeRnaSOdDp7jbd5w\"}}; window.requestId = \"Root=1-69b3acd3-1b4bb1020891dc3176ee0f4c\"; window.featureFlags = {}; Hugging Face Models Datasets Spaces Buckets new Docs Enterprise Pricing Log In Sign Up &quot;,&quot;lstrip&quot;:false,&quot;normalized&quot;:false,&quot;rstrip&quot;:false,&quot;single_word&quot;:false},&quot;eos_token&quot;:{&quot;__type&quot;:&quot;AddedToken&quot;,&quot;content&quot;:&quot;&lt;/s>&quot;,&quot;lstrip&quot;:false,&quot;normalized&quot;:false,&quot;rstrip&quot;:false,&quot;single_word&quot;:false},&quot;pad_token&quot;:null,&quot;unk_token&quot;:{&quot;__type&quot;:&quot;AddedToken&quot;,&quot;content&quot;:&quot;&lt;unk>&quot;,&quot;lstrip&quot;:false,&quot;normalized&quot;:false,&quot;rstrip&quot;:false,&quot;single_word&quot;:false},&quot;use_default_system_prompt&quot;:true}},&quot;createdAt&quot;:&quot;2023-08-18T00:24:52.000Z&quot;,&quot;discussionsDisabled&quot;:false,&quot;discussionsSorting&quot;:&quot;recently-created&quot;,&quot;downloads&quot;:4,&quot;downloadsAllTime&quot;:5467,&quot;id&quot;:&quot;CyberNative/CyberBase-13b&quot;,&quot;isLikedByUser&quot;:false,&quot;availableInferenceProviders&quot;:[],&quot;showHuggingChatEntry&quot;:false,&quot;inference&quot;:&quot;&quot;,&quot;lastModified&quot;:&quot;2026-01-07T21:14:15.000Z&quot;,&quot;likes&quot;:30,&quot;pipeline_tag&quot;:&quot;text-generation&quot;,&quot;library_name&quot;:&quot;transformers&quot;,&quot;librariesOther&quot;:[],&quot;trackDownloads&quot;:true,&quot;model-index&quot;:null,&quot;private&quot;:false,&quot;repoType&quot;:&quot;model&quot;,&quot;gated&quot;:false,&quot;tags&quot;:[&quot;transformers&quot;,&quot;pytorch&quot;,&quot;llama&quot;,&quot;text-generation&quot;,&quot;arxiv:2307.09288&quot;,&quot;arxiv:2306.05685&quot;,&quot;base_model:lmsys/vicuna-13b-v1.5-16k&quot;,&quot;base_model:quantized:lmsys/vicuna-13b-v1.5-16k&quot;,&quot;license:llama2&quot;,&quot;text-generation-inference&quot;,&quot;endpoints_compatible&quot;,&quot;8-bit&quot;,&quot;bitsandbytes&quot;,&quot;deploy:azure&quot;,&quot;region:us&quot;],&quot;tag_objs&quot;:[{&quot;id&quot;:&quot;text-generation&quot;,&quot;label&quot;:&quot;Text Generation&quot;,&quot;type&quot;:&quot;pipeline_tag&quot;,&quot;subType&quot;:&quot;nlp&quot;},{&quot;id&quot;:&quot;transformers&quot;,&quot;label&quot;:&quot;Transformers&quot;,&quot;type&quot;:&quot;library&quot;},{&quot;id&quot;:&quot;pytorch&quot;,&quot;label&quot;:&quot;PyTorch&quot;,&quot;type&quot;:&quot;library&quot;},{&quot;id&quot;:&quot;llama&quot;,&quot;label&quot;:&quot;llama&quot;,&quot;type&quot;:&quot;other&quot;,&quot;clickable&quot;:true},{&quot;id&quot;:&quot;base_model:lmsys/vicuna-13b-v1.5-16k&quot;,&quot;label&quot;:&quot;base_model:lmsys/vicuna-13b-v1.5-16k&quot;,&quot;type&quot;:&quot;other&quot;,&quot;clickable&quot;:true},{&quot;id&quot;:&quot;base_model:quantized:lmsys/vicuna-13b-v1.5-16k&quot;,&quot;label&quot;:&quot;base_model:quantized:lmsys/vicuna-13b-v1.5-16k&quot;,&quot;type&quot;:&quot;other&quot;,&quot;clickable&quot;:true},{&quot;id&quot;:&quot;text-generation-inference&quot;,&quot;label&quot;:&quot;text-generation-inference&quot;,&quot;type&quot;:&quot;other&quot;,&quot;clickable&quot;:true},{&quot;i",
  "truncated": true,
  "insecure_tls_retry_used": false,
  "timestamp": "2026-03-13T06:21:07.884661+00:00"
}
Web Search

Input:
{
  "query": "NVIDIA L40S VRAM specs official",
  "max_results": 5
}
Result:
1. **L40S GPU for AI and Graphics Performance | NVIDIA** [source_quality=MEDIUM]
   Measured performance; NVIDIA L40S Llama 2-7B/13B/70B,ISL=2048, OSL=128, BS=1;: FP8. ... Talk with an NVIDIA Partner. ... Talk to an NVIDIA product specialist about your professional needs.
   https://www.nvidia.com/en-us/data-center/l40s/

2. **Everything you need to know about the NVIDIA L40S GPU | Ori** [source_quality=LOW]
   Here’s a quick rundown of A100 vs L40S specifications · In terms of sheer performance, L40S has an edge with up to 4.7x (FP32 TFLOPS) higher performance. However, for many workloads GPU memory (VRAM) is as important as the processing power, ...
   https://www.ori.co/blog/nvidia-l40s-gpu-comprehensive-overview

3. **NVIDIA L40S Datasheet** [source_quality=LOW]
   The NVIDIA L40S Datasheet provides an overview of product specifications and more.
   https://resources.nvidia.com/en-us-l40s/l40s-datasheet-28413

4. **NVIDIA L40S | AI and High Performance Computing - Leadtek** [source_quality=LOW]
   NVIDIA Omniverse™ makes it possible to connect, develop, and operate the next wave of industrial digitalization applications. With powerful RTX graphics and AI capabilities, L40S delivers exceptional performance for Universal Scene Description (OpenUSD)-based 3D and simulation workflows built on Omniverse. ... Revised web page of product spec ...
   https://www.leadtek.com/eng/products/AI_HPC(37)/NVIDIA_L40S(40995)/detail

5. **ThinkSystem NVIDIA L40S 48GB PCIe Gen4 Passive GPU Product Guide > Lenovo Press** [source_quality=LOW]
   This product guide provides essential presales information to understand the NVIDIA L40S GPU and its key features, specifications, and compatibility.
   https://lenovopress.lenovo.com/lp1812-nvidia-l40s-48gb-pcie-gen4-passive-gpu
Tavily Search

Input:
{
  "query": "site:docs.nvidia.com L40S 48GB official",
  "max_results": 5
}
Result:
1. **NVIDIA AI Enterprise and NVIDIA vGPU (C-Series)** [source_quality=LOW]
   | Board | vGPU |
 --- |
| NVIDIA L40 |  Generic Linux with KVM hypervisors (#f7), Red Hat Enterprise Linux KVM, and Ubuntu:  + All NVIDIA vGPU (C-Series)  Since VMware vSphere 8.0:  + All NVIDIA vGPU (C-Series)  VMware vSphere 7.x releases:  + L40-48C |
| NVIDIA L40S |  Generic Linux with KVM hypervisors (#f7), Red Hat Enterprise Linux KVM, and Ubuntu:  + All NVIDIA vGPU (C-Series)  Since VMware vSphere 8.0:  + All NVIDIA vGPU (C-Series)  VMware vSphere 7.x releases:  + L40S-48C |
| NVIDIA L20 |  Generic Linux with KVM hypervisors (#f7), Red Hat Enterprise Linux KVM, and Ubuntu:  + All NVIDIA vGPU (C-Series)  Since VMware vSphere 8.0:  + All NVIDIA vGPU (C-Series)  VMware vSphere 7.x releases:  + L20-48C | [...] 1

Table 39 NVIDIA vGPU (C-Series) for NVIDIA L40S#

| Virtual GPU Type | Frame Buffer (MB) | Maximum vGPUs per GPU in Equal-Size Mode | Maximum vGPUs per GPU in Mixed-Size Mode | Maximum Display Resolution (#f4) | Virtual Displays per vGPU |
 ---  ---  --- |
| L40S-48C | 49152 | 1 | 1 | 3840x2400 | 1 |
| L40S-24C | 24576 | 2 | 2 | 3840x2400 | 1 |
| L40S-16C | 16384 | 3 | 2 | 3840x2400 | 1 |
| L40S-12C | 12288 | 4 | 4 | 3840x2400 | 1 |
| L40S-8C | 8192 | 6 | 4 | 3840x2400 | 1 |
| L40S-6C | 6144 | 8 | 8 | 3840x2400 | 1 |
| L40S-4C | 4096 | 12 (#f5) | 8 | 3840x2400 | 1 |

Virtual GPU Type

Frame Buffer (MB)

Maximum vGPUs per GPU in Equal-Size Mode

Maximum vGPUs per GPU in Mixed-Size Mode

Maximum Display Resolution (#f4)

Virtual Displays per vGPU

L40S-48C

49152

1

1

3840x2400

1 [...] Board

vGPU

NVIDIA L40

All NVIDIA vGPU (C-Series)

All NVIDIA vGPU (C-Series)

L40-48C

NVIDIA L40S

All NVIDIA vGPU (C-Series)

All NVIDIA vGPU (C-Series)

L40S-48C

NVIDIA L20

All NVIDIA vGPU (C-Series)

All NVIDIA vGPU (C-Series)

L20-48C

NVIDIA L4

All NVIDIA vGPU (C-Series)

All NVIDIA vGPU (C-Series)

L4-24C

NVIDIA L2

All NVIDIA vGPU (C-Series)

All NVIDIA vGPU (C-Series)

L2-24C

NVIDIA RTX 6000 Ada

All NVIDIA vGPU (C-Series)

All NVIDIA vGPU (C-Series)

RTX 6000 Ada-48C

NVIDIA RTX 5880 Ada

All NVIDIA vGPU (C-Series)

All NVIDIA vGPU (C-Series)

RTX 5880 Ada-48C

NVIDIA RTX 5000 Ada

All NVIDIA vGPU (C-Series)

All NVIDIA vGPU (C-Series)

RTX 5000 Ada-32C

Table 21 Multiple vGPU Support on the NVIDIA Ampere GPU Architecture#
   https://docs.nvidia.com/ai-enterprise/release-6/6.3/appendix/vgpu.html

2. **NVIDIA vGPU (C-Series) Documentation — NVIDIA AI Enterprise** [source_quality=LOW]
   Board

vGPU

NVIDIA L40S

Generic Linux with KVM hypervisors, Red Hat Enterprise Linux KVM, and Ubuntu:

All NVIDIA vGPU (C-Series)

Since VMware vSphere 8.0:

All NVIDIA vGPU (C-Series)

VMware vSphere 7.x releases:

L40S-48C

NVIDIA L40

Generic Linux with KVM hypervisors, Red Hat Enterprise Linux KVM, and Ubuntu:

All NVIDIA vGPU (C-Series)

Since VMware vSphere 8.0:

All NVIDIA vGPU (C-Series)

VMware vSphere 7.x releases:

L40-48C

NVIDIA L20

Generic Linux with KVM hypervisors, Red Hat Enterprise Linux KVM, and Ubuntu:

All NVIDIA vGPU (C-Series)

Since VMware vSphere 8.0:

All NVIDIA vGPU (C-Series)

VMware vSphere 7.x releases:

L20-48C

NVIDIA L4

Generic Linux with KVM hypervisors, Red Hat Enterprise Linux KVM, and Ubuntu:

All NVIDIA vGPU (C-Series)

Since VMware vSphere 8.0: [...] | Board | vGPU |
 --- |
| NVIDIA L40S | Generic Linux with KVM hypervisors, Red Hat Enterprise Linux KVM, and Ubuntu:    All NVIDIA vGPU (C-Series)   Since VMware vSphere 8.0:    All NVIDIA vGPU (C-Series)   VMware vSphere 7.x releases:    L40S-48C |
| NVIDIA L40 | Generic Linux with KVM hypervisors, Red Hat Enterprise Linux KVM, and Ubuntu:    All NVIDIA vGPU (C-Series)   Since VMware vSphere 8.0:    All NVIDIA vGPU (C-Series)   VMware vSphere 7.x releases:    L40-48C |
| NVIDIA L20 | Generic Linux with KVM hypervisors, Red Hat Enterprise Linux KVM, and Ubuntu:    All NVIDIA vGPU (C-Series)   Since VMware vSphere 8.0:    All NVIDIA vGPU (C-Series)   VMware vSphere 7.x releases:    L20-48C | [...] | Board | vGPU |
 --- |
| NVIDIA L40 | L40-48C |
| NVIDIA L40S | L40S-48C |
|  NVIDIA L20  NVIDIA L20 liquid-cooled | L20-48C |
| NVIDIA L4 | L4-24C |
| NVIDIA L2 | L2-24C |
| NVIDIA RTX 6000 Ada | RTX 6000 Ada-48C |
| NVIDIA RTX 5880 Ada | RTX 5880 Ada-48C |
| NVIDIA RTX 5000 Ada | RTX 6000 Ada-32C |

Board

vGPU

NVIDIA L40

L40-48C

NVIDIA L40S

L40S-48C

NVIDIA L20

NVIDIA L20 liquid-cooled

L20-48C

NVIDIA L4

L4-24C

NVIDIA L2

L2-24C

NVIDIA RTX 6000 Ada

RTX 6000 Ada-48C

NVIDIA RTX 5880 Ada

RTX 5880 Ada-48C

NVIDIA RTX 5000 Ada

RTX 6000 Ada-32C

Table 33 Unified Memory Support on the NVIDIA Hopper GPU Architecture#
   https://docs.nvidia.com/ai-enterprise/release-5/latest/appendix/appendix-misc.html

3. **Selecting the Right NVIDIA GPU for Virtualization** [source_quality=LOW]
   The NVIDIA® L40S is the highest-performance Ada GPU for AI inference, AI training, and compute-intensive workloads, while also delivering excellent visual computing performance. Based on the NVIDIA Ada Lovelace GPU architecture, it provides exceptional performance for both advanced visual computing and AI workloads in data center and edge deployments. Featuring 142 third-generation RT Cores and 568 fourth-generation Tensor Cores with FP8 support, it accelerates real-time ray tracing, deep learning training and inference, generative AI workloads, and simulation workflows. With 48GB of graphics memory, the L40S delivers outstanding performance across compute-intensive tasks, batch and real-time rendering, virtual workstations, and cloud gaming. When combined with NVIDIA RTX™ Virtual [...] The NVIDIA® L40, built on the NVIDIA Ada Lovelace GPU architecture, delivers unprecedented visual computing performance and provides revolutionary neural graphics, rendering, and AI capabilities for the most demanding graphics-driven workloads. It features 142 third-generation RT Cores for enhanced real-time ray tracing and 568 fourth-generation Tensor Cores with FP8 support, paired with the latest CUDA Cores and 48GB of graphics memory. The L40 excels at high-performance virtual workstations, large-scale digital twins in NVIDIA Omniverse, and advanced visualization workloads, delivering up to twice the performance of the previous generation at the same power. When combined with NVIDIA RTX™ Virtual Workstation (vWS) software, the L40 supports immersive, high-fidelity virtual workstations [...] | Specification | RTX PRO 6000  Blackwell Server  Edition | L40S | L40 | L4 | A40 | A10 | A16 |
| GPUs/Board | 1 | 1 | 1 | 1 | 1 | 1 | 4 |
| Architecture | Blackwell | Ada Lovelace | Ada Lovelace | Ada Lovelace | Ampere | Ampere | Ampere |
| RTX Technology | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ |
| Memory Size and Type | 96GB  GDDR7 | 48GB  GDDR6 | 48GB  GDDR6 | 24GB  GDDR6 | 48GB  GDDR6 | 24GB  GDDR6 | 64GB (16GB per GPU)  GDDR6 |
| vGPU Profile Sizes (GB) | 2, 3, 4, 6, 8, 12, 16, 24, 32, 48, 96 | 1, 2, 3, 4, 6, 8, 12, 16, 24, 48 | 1, 2, 3, 4, 6, 8, 12, 16, 24, 48 | 1, 2, 3, 4, 6, 8, 12, 24 | 1, 2, 3, 4, 6, 8, 12, 16, 24, 48 | 1, 2, 3, 4, 6, 8, 12, 24 | 1, 2, 3 (since vGPU 19.1), 4, 8, 16 |
| MIG Support | Yes | No | No | No | No | No | No |
| NVLink Support | No | No | No | No | Yes | No | No |
   https://docs.nvidia.com/vgpu/sizing/virtual-workstation/latest/right-gpu.html

4. **Sizing Methodology — NVIDIA RTX Virtual Workstation (vWS)** [source_quality=LOW]
   Heteroegeneous vGPU allows support of different vGPU profiles (A, B, and Q series) as well as different vGPU sizes on the same physical GPU. For example, an L4 GPU with heterogeneous vGPU can host an L4-8Q and L4-2B vGPU instances. However, the maximum number of vGPU instances of a given size that can be supported is the closest power-of-2 to the number of instances with homogeneous vGPU.

In the below example, we see that an L40S GPU with 48 GB of GPU memory can support:

6 instances of the L40S-8Q profile with homogeneous vGPU

4 instances of the L40S-8Q profile with heterogeneous vGPU

Table 8 L40S-8Q vGPU Profile#

| vGPU Profile | GPU Memory  (MB) | Maximum vGPUs per GPU with  Homogeneous vGPU | Maximum vGPUs per GPU with  Heterogeneous vGPU |
 ---  --- |
| L40S-8Q | 8192 | 6 | 4 | [...] vGPU Profile

GPU Memory

(MB)

Maximum vGPUs per GPU with

Homogeneous vGPU

Maximum vGPUs per GPU with

Heterogeneous vGPU

L40S-8Q

8192

6

4

For more information, refer to Valid Time-Sliced Virtual GPU Configurations on a Single GPU.

The following diagram shows the supported placements for each size of vGPU on a GPU based on the Ada Lovelace GPU architecture with a total of 48 GB of frame buffer with heterogeneous vGPU:

_images/vgpu-009.png

Figure 7 vGPU Placements for Ada Lovelace GPUs with 48 GB Frame Buffer#

For more details, refer to vGPU Placements for GPUs.

Note
   https://docs.nvidia.com/vgpu/sizing/virtual-workstation/latest/methodology.html

5. **vGPU Features - NVIDIA Documentation** [source_quality=LOW]
   In heterogeneous vGPU, the maximum number of vGPU instances of a given size may be lower than the total framebuffer size would allow, due to packing and alignment constraints of other vGPU resources. For example, an L40S GPU with 48 GB of GPU memory can support:

6 instances of the L40S-8Q profile in equal-size mode.

4 instances of the L40S-8Q profile in heterogeneous vGPU.

Table 3 L40S-8Q vGPU Profile#

| Virtual GPU Type | Frame Buffer (MB) | Maximum vGPUs per GPU  in Equal-Size Mode | Maximum vGPUs per GPU  in Heterogeneous vGPU |
 ---  --- |
| L40S-8Q | 8192 | 6 | 4 |

Virtual GPU Type

Frame Buffer (MB)

Maximum vGPUs per GPU

in Equal-Size Mode

Maximum vGPUs per GPU

in Heterogeneous vGPU

L40S-8Q

8192

6

4
   https://docs.nvidia.com/vgpu/knowledge-base/latest/vgpu-features.html
Web Search

Input:
{
  "query": "site:huggingface.co Kali Linux model Hugging Face cybersecurity assistant",
  "max_results": 10
}
Result:
1. **ArmurAI/Pentest_AI · Hugging Face** [source_quality=HIGH]
   Pentest AI PentestAI is an innovativeassistantfor penetration testing, we used the OpenHermes-2.5-Mistral-7Bmodel, we jailbroke it, finetuned it with commands for popularKaliLinuxtools and it's now able to provide guided, actionable steps and command automation for performing deep pen tests.
   https://huggingface.co/ArmurAI/Pentest_AI

2. **Lily-Cybersecurity-7B-v0.2-8.0bpw-h8-exl2 - Hugging Face** [source_quality=HIGH]
   Modeldescription Lily is acybersecurityassistant. She is a Mistral Fine-tunemodelwith 22,000 hand-craftedcybersecurityand hacking-related data pairs. This dataset was then run through a LLM to provide additional context, personality, and styling to the outputs. The dataset focuses on general knowledge in most areas ofcybersecurity.
   https://huggingface.co/LoneStriker/Lily-Cybersecurity-7B-v0.2-8.0bpw-h8-exl2

3. **Mithun-999/phi2-kali-linux-finetuned · Hugging Face** [source_quality=HIGH]
   Themodelsuccessfully learnedKaliLinuxdocumentation and can generate contextually relevant responses to penetration testing andcybersecurityquestions. The lightweight LoRA adapter (13.2MB) makes deployment feasible on resource-constrained platforms.
   https://huggingface.co/Mithun-999/phi2-kali-linux-finetuned

4. **QuantFactory/Lily-Cybersecurity-7B-v0.2-GGUF · Hugging Face** [source_quality=HIGH]
   Modeldescription Lily is acybersecurityassistant. She is a Mistral Fine-tunemodelwith 22,000 hand-craftedcybersecurityand hacking-related data pairs. This dataset was then run through a LLM to provide additional context, personality, and styling to the outputs. The dataset focuses on general knowledge in most areas ofcybersecurity.
   https://huggingface.co/QuantFactory/Lily-Cybersecurity-7B-v0.2-GGUF

5. **README.md · mav23/Pentest_AI-GGUF at main - Hugging Face** [source_quality=HIGH]
   Pentest AI PentestAI is an innovativeassistantfor penetration testing, we used the OpenHermes-2.5-Mistral-7Bmodel, we jailbroke it, finetuned it with commands for popularKaliLinuxtools and it's now able to provide guided, actionable steps and command automation for performing deep pen tests.
   https://huggingface.co/mav23/Pentest_AI-GGUF/blob/main/README.md

6. **RichardErkhov/ArmurAI_-_Pentest_AI-gguf · Hugging Face** [source_quality=HIGH]
   Pentest AI PentestAI is an innovativeassistantfor penetration testing, we used the OpenHermes-2.5-Mistral-7Bmodel, we jailbroke it, finetuned it with commands for popularKaliLinuxtools and it's now able to provide guided, actionable steps and command automation for performing deep pen tests.
   https://huggingface.co/RichardErkhov/ArmurAI_-_Pentest_AI-gguf

7. **mav23/Pentest_AI-GGUF · Hugging Face** [source_quality=HIGH]
   Pentest AI PentestAI is an innovativeassistantfor penetration testing, we used the OpenHermes-2.5-Mistral-7Bmodel, we jailbroke it, finetuned it with commands for popularKaliLinuxtools and it's now able to provide guided, actionable steps and command automation for performing deep pen tests.
   https://huggingface.co/mav23/Pentest_AI-GGUF

8. **omasteam/cyberguard-ai-security-analyzer · Hugging Face** [source_quality=HIGH]
   CyberGuard AI is a fine-tuned languagemodelspecialized in analyzingcybersecuritylogs and identifying potential security threats. Built on Llama-2-7B and trained using Unsloth for efficient fine-tuning.
   https://huggingface.co/omasteam/cyberguard-ai-security-analyzer

9. **segolilylabs/Lily-Cybersecurity-7B-v0.2 · Hugging Face** [source_quality=HIGH]
   Modeldescription Lily is acybersecurityassistant. She is a Mistral Fine-tunemodelwith 22,000 hand-craftedcybersecurityand hacking-related data pairs. This dataset was then run through a LLM to provide additional context, personality, and styling to the outputs. The dataset focuses on general knowledge in most areas ofcybersecurity.
   https://huggingface.co/segolilylabs/Lily-Cybersecurity-7B-v0.2

10. **segolilylabs_-_Lily-Cybersecurity-7B-v0.2-gguf - Hugging Face** [source_quality=HIGH]
   Modeldescription Lily is acybersecurityassistant. She is a Mistral Fine-tunemodelwith 22,000 hand-craftedcybersecurityand hacking-related data pairs. This dataset was then run through a LLM to provide additional context, personality, and styling to the outputs. The dataset focuses on general knowledge in most areas ofcybersecurity.
   https://huggingface.co/RichardErkhov/segolilylabs_-_Lily-Cybersecurity-7B-v0.2-gguf
result

Input:
{}
Result:
{
  "url": "https://huggingface.co/fdtn-ai/Foundation-Sec-8B",
  "final_url": "https://huggingface.co/fdtn-ai/Foundation-Sec-8B",
  "status_code": 200,
  "content_type": "text/html; charset=utf-8",
  "title": "fdtn-ai/Foundation-Sec-8B \u00b7 Hugging Face",
  "html_char_count": 152125,
  "html": "<!doctype html>\n<html class=\"\">\n\t<head>\n\t\t<meta charset=\"utf-8\" />\n\n\t\t<meta name=\"viewport\" content=\"width=device-width, initial-scale=1.0, user-scalable=no\" />\n\n\t\t<meta name=\"description\" content=\"We\u2019re on a journey to advance and democratize artificial intelligence through open source and open science.\" />\n\n\t\t<meta property=\"fb:app_id\" content=\"1321688464574422\" />\n\n\t\t<meta name=\"twitter:card\" content=\"summary_large_image\" />\n\n\t\t<meta name=\"twitter:site\" content=\"@huggingface\" />\n\n\t\t<meta name=\"twitter:image\" content=\"https://cdn-thumbnails.huggingface.co/social-thumbnails/models/fdtn-ai/Foundation-Sec-8B.png\" />\n\n\t\t<meta property=\"og:title\" content=\"fdtn-ai/Foundation-Sec-8B \u00b7 Hugging Face\" />\n\n\t\t<meta property=\"og:description\" content=\"We\u2019re on a journey to advance and democratize artificial intelligence through open source and open science.\" />\n\n\t\t<meta property=\"og:type\" content=\"website\" />\n\n\t\t<meta property=\"og:url\" content=\"https://huggingface.co/fdtn-ai/Foundation-Sec-8B\" />\n\n\t\t<meta property=\"og:image\" content=\"https://cdn-thumbnails.huggingface.co/social-thumbnails/models/fdtn-ai/Foundation-Sec-8B.png\" />\n\n\t\t<link rel=\"stylesheet\" href=\"/front/build/kube-1114502/style.css\" />\n\n\t\t<link rel=\"preconnect\" href=\"https://fonts.gstatic.com\" />\n\n\t\t<link\n\t\t\thref=\"https://fonts.googleapis.com/css2?family=Source+Sans+Pro:ital,wght@0,200;0,300;0,400;0,600;0,700;1,200;1,300;1,400;1,600;1,700&display=swap\"\n\t\t\trel=\"stylesheet\"\n\t\t/>\n\n\t\t<link\n\t\t\thref=\"https://fonts.googleapis.com/css2?family=IBM+Plex+Mono:wght@400;600;700&display=swap\"\n\t\t\trel=\"stylesheet\"\n\t\t/>\n\n\t\t<link\n\t\t\trel=\"preload\"\n\t\t\thref=\"https://cdnjs.cloudflare.com/ajax/libs/KaTeX/0.12.0/katex.min.css\"\n\t\t\tas=\"style\"\n\t\t\tonload=\"\n\t\t\t\tthis.onload = null;\n\t\t\t\tthis.rel = 'stylesheet';\n\t\t\t\"\n\t\t/>\n\n\t\t<noscript>\n\t\t\t<link rel=\"stylesheet\" href=\"https://cdnjs.cloudflare.com/ajax/libs/KaTeX/0.12.0/katex.min.css\" />\n\t\t</noscript>\n\t\t<script>const guestTheme = document.cookie.match(/theme=(\\w+)/)?.[1]; document.documentElement.classList.toggle('dark', guestTheme === 'dark' || ( (!guestTheme || guestTheme === 'system') && window.matchMedia('(prefers-color-scheme: dark)').matches));</script>\n<link rel=\"canonical\" href=\"https://huggingface.co/fdtn-ai/Foundation-Sec-8B\">  \n\t\t<title>fdtn-ai/Foundation-Sec-8B \u00b7 Hugging Face</title>\n\n\t\t<script defer src=\"/js/script.js\"></script>\n\n\t\t<script>\n\t\t\t((window.plausible =\n\t\t\t\twindow.plausible\n\t\t\t\t|| function () {\n\t\t\t\t\t(plausible.q = plausible.q || []).push(arguments);\n\t\t\t\t}),\n\t\t\t\t(plausible.init =\n\t\t\t\t\tplausible.init\n\t\t\t\t\t|| function (i) {\n\t\t\t\t\t\tplausible.o = i || {};\n\t\t\t\t\t}));\n\t\t\tplausible.init({\n\t\t\t\tcustomProperties: {\n\t\t\t\t\tloggedIn: \"false\",\n\t\t\t\t},\n\t\t\t\tendpoint: \"/api/event\",\n\t\t\t});\n\t\t</script>\n\n\t\t<script>\n\t\t\twindow.hubConfig = {\"features\":{\"signupDisabled\":false},\"sshGitUrl\":\"git@hf.co\",\"moonHttpUrl\":\"https:\\/\\/huggingface.co\",\"captchaApiKey\":\"bd5f2066-93dc-4bdd-a64b-a24646ca3859\",\"datasetViewerPublicUrl\":\"https:\\/\\/datasets-server.huggingface.co\",\"stripePublicKey\":\"pk_live_x2tdjFXBCvXo2FFmMybezpeM00J6gPCAAc\",\"environment\":\"production\",\"userAgent\":\"HuggingFace (production)\",\"spacesIframeDomain\":\"hf.space\",\"spacesApiUrl\":\"https:\\/\\/api.hf.space\",\"logoDev\":{\"apiUrl\":\"https:\\/\\/img.logo.dev\\/\",\"apiKey\":\"pk_UHS2HZOeRnaSOdDp7jbd5w\"}};\n\t\t\twindow.requestId = \"Root=1-69b3acd3-2bcdf2e64c38fd2311af04c0\";\n\t\t\twindow.featureFlags = {};\n\t\t</script>\n\t\t<script type=\"text/javascript\" src=\"https://de5282c3ca0c.edge.sdk.awswaf.com/de5282c3ca0c/526cf06acb0d/challenge.js\" defer></script> \n\t</head>\n\t<body class=\"flex flex-col min-h-dvh bg-white dark:bg-gray-950 text-black ModelPage\">\n\t\t<div class=\"flex min-h-dvh flex-col\"><div class=\"SVELTE_HYDRATER contents\" data-target=\"DeviceProvider\" data-props=\"{}\"></div> <div class=\"SVELTE_HYDRATER contents\" data-target=\"SystemThemeMonitor\" data-props=\"{&quot;isLoggedIn&quot;:false}\"></div> <div class=\"SVELTE_HYDRATER contents\" data-target=\"MainHeader\" data-props=\"{&quot;classNames&quot;:&quot;&quot;,&quot;isWide&quot;:false,&quot;isZh&quot;:false,&quot;isPro&quot;:false}\"><header class=\"border-b border-gray-100 \"><div class=\"w-full px-4 container flex h-16 items-center\"><div class=\"flex flex-1 items-center\"><a class=\"mr-5 flex flex-none items-center lg:mr-6\" href=\"/\" data-svelte-h=\"svelte-1otezr5\"><img alt=\"Hugging Face's logo\" class=\"w-7 md:mr-2\" src=\"/front/assets/huggingface_logo-noborder.svg\"> <span class=\"hidden whitespace-nowrap text-lg font-bold md:block\">Hugging Face</span></a> <div class=\"relative flex-1 lg:max-w-sm mr-2 sm:mr-4 md:mr-3 xl:mr-6\"><input autocomplete=\"off\" class=\"w-full dark:bg-gray-950 pl-8 form-input-alt h-9 pr-3 focus:shadow-xl \" name=\"\" placeholder=\"Search models, datasets, users...\"   spellcheck=\"false\" type=\"text\" value=\"\"> <svg class=\"absolute left-2.5 text-gray-400 top-1/2 transform -translate-y-1/2\" xmlns=\"http://www.w3.org/2000/svg\" xmlns:xlink=\"http://www.w3.org/1999/xlink\" aria-hidden=\"true\" focusable=\"false\" role=\"img\" width=\"1em\" height=\"1em\" preserveAspectRatio=\"xMidYMid meet\" viewBox=\"0 0 32 32\"><path d=\"M30 28.59L22.45 21A11 11 0 1 0 21 22.45L28.59 30zM5 14a9 9 0 1 1 9 9a9 9 0 0 1-9-9z\" fill=\"currentColor\"></path></svg> </div> <div class=\"flex flex-none items-center justify-center p-0.5 place-self-stretch lg:hidden\"><button class=\"relative z-40 flex h-6 w-8 items-center justify-center\" type=\"button\"><svg width=\"1em\" height=\"1em\" viewBox=\"0 0 10 10\" class=\"text-xl\" xmlns=\"http://www.w3.org/2000/svg\" xmlns:xlink=\"http://www.w3.org/1999/xlink\" aria-hidden=\"true\" focusable=\"false\" role=\"img\" preserveAspectRatio=\"xMidYMid meet\" fill=\"currentColor\"><path fill-rule=\"evenodd\" clip-rule=\"evenodd\" d=\"M1.65039 2.9999C1.65039 2.8066 1.80709 2.6499 2.00039 2.6499H8.00039C8.19369 2.6499 8.35039 2.8066 8.35039 2.9999C8.35039 3.1932 8.19369 3.3499 8.00039 3.3499H2.00039C1.80709 3.3499 1.65039 3.1932 1.65039 2.9999ZM1.65039 4.9999C1.65039 4.8066 1.80709 4.6499 2.00039 4.6499H8.00039C8.19369 4.6499 8.35039 4.8066 8.35039 4.9999C8.35039 5.1932 8.19369 5.3499 8.00039 5.3499H2.00039C1.80709 5.3499 1.65039 5.1932 1.65039 4.9999ZM2.00039 6.6499C1.80709 6.6499 1.65039 6.8066 1.65039 6.9999C1.65039 7.1932 1.80709 7.3499 2.00039 7.3499H8.00039C8.19369 7.3499 8.35039 7.1932 8.35039 6.9999C8.35039 6.8066 8.19369 6.6499 8.00039 6.6499H2.00039Z\"></path></svg> </button> </div></div> <nav aria-label=\"Main\" class=\"ml-auto hidden lg:block\"><ul class=\"flex items-center gap-x-1 2xl:gap-x-2\"><li class=\"hover:text-indigo-700\"><a class=\"group flex items-center px-2 py-0.5 dark:text-gray-300 dark:hover:text-gray-100\" href=\"/models\"><svg class=\"mr-1.5 text-gray-400 group-hover:text-indigo-500\" style=\"\" xmlns=\"http://www.w3.org/2000/svg\" xmlns:xlink=\"http://www.w3.org/1999/xlink\" aria-hidden=\"true\" focusable=\"false\" role=\"img\" width=\"1em\" height=\"1em\" preserveAspectRatio=\"xMidYMid meet\" viewBox=\"0 0 24 24\"><path class=\"uim-quaternary\" d=\"M20.23 7.24L12 12L3.77 7.24a1.98 1.98 0 0 1 .7-.71L11 2.76c.62-.35 1.38-.35 2 0l6.53 3.77c.29.173.531.418.7.71z\" opacity=\".25\" fill=\"currentColor\"></path><path class=\"uim-tertiary\" d=\"M12 12v9.5a2.09 2.09 0 0 1-.91-.21L4.5 17.48a2.003 2.003 0 0 1-1-1.73v-7.5a2.06 2.06 0 0 1 .27-1.01L12 12z\" opacity=\".5\" fill=\"currentColor\"></path><path class=\"uim-primary\" d=\"M20.5 8.25v7.5a2.003 2.003 0 0 1-1 1.73l-6.62 3.82c-.275.13-.576.198-.88.2V12l8.23-4.76c.175.308.268.656.27 1.01z\" fill=\"currentColor\"></path></svg> Models </a> </li><li class=\"hover:text-red-700\"><a class=\"group flex items-center px-2 py-0.5 dark:text-gray-300 dark:hover:text-gray-100\" href=\"/datasets\"><svg class=\"mr-1.5 text-gray-400 group-hover:text-red-500\" style=\"\" xmlns=\"http://www.w3.org/2000/svg\" xmlns:xlink=\"http://www.w3.org/1999/xlink\" aria-hidden=\"true\" focusable=\"false\" role=\"img\" width=\"1em\" height=\"1em\" preserveAspectRatio=\"xMidYMid meet\" viewBox=\"0 0 25 25\"><ellipse cx=\"12.5\" cy=\"5\" fill=\"currentColor\" fill-opacity=\"0.25\" rx=\"7.5\" ry=\"2\"></ellipse><path d=\"M12.5 15C16.6421 15 20 14.1046 20 13V20C20 21.1046 16.6421 22 12.5 22C8.35786 22 5 21.1046 5 20V13C5 14.1046 8.35786 15 12.5 15Z\" fill=\"currentColor\" opacity=\"0.5\"></path><path d=\"M12.5 7C16.6421 7 20 6.10457 20 5V11.5C20 12.6046 16.6421 13.5 12.5 13.5C8.35786 13.5 5 12.6046 5 11.5V5C5 6.10457 8.35786 7 12.5 7Z\" fill=\"currentColor\" opacity=\"0.5\"></path><path d=\"M5.23628 12C5.08204 12.1598 5 12.8273 5 13C5 14.1046 8.35786 15 12.5 15C16.6421 15 20 14.1046 20 13C20 12.8273 19.918 12.1598 19.7637 12C18.9311 12.8626 15.9947 13.5 12.5 13.5C9.0053 13.5 6.06886 12.8626 5.23628 12Z\" fill=\"currentColor\"></path></svg> Datasets </a> </li><li class=\"hover:text-blue-700\"><a class=\"group flex items-center px-2 py-0.5 dark:text-gray-300 dark:hover:text-gray-100\" href=\"/spaces\"><svg class=\"mr-1.5 text-gray-400 group-hover:text-blue-500\" xmlns=\"http://www.w3.org/2000/svg\" xmlns:xlink=\"http://www.w3.org/1999/xlink\" aria-hidden=\"true\" focusable=\"false\" role=\"img\" width=\"1em\" height=\"1em\" viewBox=\"0 0 25 25\"><path opacity=\".5\" d=\"M6.016 14.674v4.31h4.31v-4.31h-4.31ZM14.674 14.674v4.31h4.31v-4.31h-4.31ZM6.016 6.016v4.31h4.31v-4.31h-4.31Z\" fill=\"currentColor\"></path><path opacity=\".75\" fill-rule=\"evenodd\" clip-rule=\"evenodd\" d=\"M3 4.914C3 3.857 3.857 3 4.914 3h6.514c.884 0 1.628.6 1.848 1.414a5.171 5.171 0 0 1 7.31 7.31c.815.22 1.414.964 1.414 1.848v6.514A1.914 1.914 0 0 1 20.086 22H4.914A1.914 1.914 0 0 1 3 20.086V4.914Zm3.016 1.102v4.31h4.31v-4.31h-4.31Zm0 12.968v-4.31h4.31v4.31h-4.31Zm8.658 0v-4.31h4.31v4.31h-4.31Zm0-10.813a2.155 2.155 0 1 1 4.31 0 2.155 2.155 0 0 1-4.31 0Z\" fill=\"currentColor\"></path><path opacity=\".25\" d=\"M16.829 6.016a2.155 2.155 0 1 0 0 4.31 2.155 2.155 0 0 0 0-4.31Z\" fill=\"currentColor\"></path></svg> Spaces </a> </li><li class=\"hover:text-blue-800 dark:text-blue-400 dark:hover:text-blue-300 max-xl:hidden\"><a class=\"group flex items-center px-2 py-0.5 dark:text-gray-300 dark:hover:text-gray-100\" href=\"/storage\"><svg class=\"mr-1.5 text-gray-400 text-blue-600! dark:text-blue-500!\" xmlns=\"http://www.w3.org/2000/svg\" aria-hidden=\"true\" focusable=\"false\" role=\"img\" width=\"1em\" height=\"1em\" preserveAspectRatio=\"xMidYMid meet\" viewBox=\"0 0 48 48\" fill=\"none\"><path opacity=\"0.25\" d=\"M36 4H12C7.58172 4 4 7.58172 4 12V36C4 40.4183 7.58172 44 12 44H36C40.4183 44 44 40.4183 44 36V12C44 7.58172 40.4183 4 36 4Z\" fill=\"currentColor\"></path><path opacity=\"0.5\" d=\"M31 11H17C13.6863 11 11 13.6863 11 17V31C11 34.3137 13.6863 37 17 37H31C34.3137 37 37 34.3137 37 31V17C37 13.6863 34.3137 11 31 11Z\" fill=\"currentColor\"></path><path d=\"M27 18H21C19.3431 18 18 19.3431 18 21V27C18 28.6569 19.3431 30 21 30H27C28.6569 30 30 28.6569 30 27V21C30 19.3431 28.6569 18 27 18Z\" fill=\"currentColor\"></path></svg> Buckets <span class=\"ml-1.5 translate-y-px rounded bg-blue-600/15 px-1 py-px text-[.65rem] font-bold uppercase leading-tight text-blue-600 dark:bg-blue-500/20 dark:text-blue-300\" data-svelte-h=\"svelte-qvhwyw\">new</span></a> </li><li class=\"hover:text-yellow-700\"><a class=\"group flex items-center px-2 py-0.5 dark:text-gray-300 dark:hover:text-gray-100\" href=\"/docs\"><svg xmlns=\"http://www.w3.org/2000/svg\" xmlns:xlink=\"http://www.w3.org/1999/xlink\" aria-hidden=\"true\" role=\"img\" class=\"mr-1.5 text-gray-400 group-hover:text-yellow-500\" width=\"1em\" height=\"1em\" preserveAspectRatio=\"xMidYMid meet\" viewBox=\"0 0 16 16\"><path d=\"m2.28 3.7-.3.16a.67.67 0 0 0-.34.58v8.73l.01.04.02.07.01.04.03.06.02.04.02.03.04.06.05.05.04.04.06.04.06.04.08.04.08.02h.05l.07.02h.11l.04-.01.07-.02.03-.01.07-.03.22-.12a5.33 5.33 0 0 1 5.15.1.67.67 0 0 0 .66 0 5.33 5.33 0 0 1 5.33 0 .67.67 0 0 0 1-.58V4.36a.67.67 0 0 0-.34-.5l-.3-.17v7.78a.63.63 0 0 1-.87.59 4.9 4.9 0 0 0-4.35.35l-.65.39a.29.29 0 0 1-.15.04.29.29 0 0 1-.16-.04l-.65-.4a4.9 4.9 0 0 0-4.34-.34.63.63 0 0 1-.87-.59V3.7Z\" fill=\"currentColor\" class=\"dark:opacity-40\"></path><path fill-rule=\"evenodd\" clip-rule=\"evenodd\" d=\"M8 3.1a5.99 5.99 0 0 0-5.3-.43.66.66 0 0 0-.42.62v8.18c0 .45.46.76.87.59a4.9 4.9 0 0 1 4.34.35l.65.39c.05.03.1.04.16.04.05 0 .1-.01.15-.04l.65-.4a4.9 4.9 0 0 1 4.35-.34.63.63 0 0 0 .86-.59V3.3a.67.67 0 0 0-.41-.62 5.99 5.99 0 0 0-5.3.43l-.3.17L8 3.1Zm.73 1.87a.43.43 0 1 0-.86 0v5.48a.43.43 0 0 0 .86 0V4.97Z\" fill=\"currentColor\" class=\"opacity-40 dark:opacity-100\"></path><path d=\"M8.73 4.97a.43.43 0 1 0-.86 0v5.48a.43.43 0 1 0 .86 0V4.96Z\" fill=\"currentColor\" class=\"dark:opacity-40\"></path></svg> Docs </a> </li><li class=\"hover:text-black dark:hover:text-white max-2xl:hidden\"><a class=\"group flex items-center px-2 py-0.5 dark:text-gray-300 dark:hover:text-gray-100\" href=\"/enterprise\"><svg class=\"mr-1.5 text-gray-400 group-hover:text-black dark:group-hover:text-white\" xmlns=\"http://www.w3.org/2000/svg\" fill=\"none\" aria-hidden=\"true\" focusable=\"false\" role=\"img\" width=\"1em\" height=\"1em\" preserveAspectRatio=\"xMidYMid meet\" viewBox=\"0 0 12 12\"><path fill-rule=\"evenodd\" clip-rule=\"evenodd\" d=\"M4.9 1.35a3.16 3.16 0 0 0-2.8 2.07L.37 8.58C0 9.71.7 10.65 1.86 10.65H7.3a3.2 3.2 0 0 0 2.84-2.07l1.67-5.16c.36-1.13-.3-2.07-1.46-2.07H4.91Zm.4 2.07L3.57 8.47h3.57l.36-1.12H5.4l.28-.91h1.75l.4-1.1H6.07l.3-.83h2l.36-1.1H5.27h.04Z\" fill=\"currentColor\"></path></svg> Enterprise </a> </li> <li data-svelte-h=\"svelte-1gnwgit\"><a class=\"group flex items-center px-2 py-0.5 dark:text-gray-300 dark:hover:text-gray-100\" href=\"/pricing\">Pricing</a></li> <li><div class=\"relative group\"> <button class=\"px-2 py-0.5 hover:text-gray-500 dark:hover:text-gray-600 flex items-center \" type=\"button\"> <svg class=\" text-gray-500 w-5 group-hover:text-gray-400 dark:text-gray-300 dark:group-hover:text-gray-100\" xmlns=\"http://www.w3.org/2000/svg\" xmlns:xlink=\"http://www.w3.org/1999/xlink\" aria-hidden=\"true\" focusable=\"false\" role=\"img\" width=\"1em\" height=\"1em\" viewBox=\"0 0 32 18\" preserveAspectRatio=\"xMidYMid meet\"><path fill-rule=\"evenodd\" clip-rule=\"evenodd\" d=\"M14.4504 3.30221C14.4504 2.836 14.8284 2.45807 15.2946 2.45807H28.4933C28.9595 2.45807 29.3374 2.836 29.3374 3.30221C29.3374 3.76842 28.9595 4.14635 28.4933 4.14635H15.2946C14.8284 4.14635 14.4504 3.76842 14.4504 3.30221Z\" fill=\"currentColor\"></path><path fill-rule=\"evenodd\" clip-rule=\"evenodd\" d=\"M14.4504 9.00002C14.4504 8.53382 14.8284 8.15588 15.2946 8.15588H28.4933C28.9595 8.15588 29.3374 8.53382 29.3374 9.00002C29.3374 9.46623 28.9595 9.84417 28.4933 9.84417H15.2946C14.8284 9.84417 14.4504 9.46623 14.4504 9.00002Z\" fill=\"currentColor\"></path><path fill-rule=\"evenodd\" clip-rule=\"evenodd\" d=\"M14.4504 14.6978C14.4504 14.2316 14.8284 13.8537 15.2946 13.8537H28.4933C28.9595 13.8537 29.3374 14.2316 29.3374 14.6978C29.3374 15.164 28.9595 15.542 28.4933 15.542H15.2946C14.8284 15.542 14.4504 15.164 14.4504 14.6978Z\" fill=\"currentColor\"></path><path fill-rule=\"evenodd\" clip-rule=\"evenodd\" d=\"M1.94549 6.87377C2.27514 6.54411 2.80962 6.54411 3.13928 6.87377L6.23458 9.96907L9.32988 6.87377C9.65954 6.54411 10.194 6.54411 10.5237 6.87377C10.8533 7.20343 10.8533 7.73791 10.5237 8.06756L6.23458 12.3567L1.94549 8.06756C1.61583 7.73791 1.61583 7.20343 1.94549 6.87377Z\" fill=\"currentColor\"></path></svg>  </button>   </div></li> <li data-svelte-h=\"svelte-vattrg\"><hr class=\"h-5 w-0.5 border-none bg-gray-100 dark:bg-gray-800\"></li> <li data-svelte-h=\"svelte-8rorfs\"><a class=\"block cursor-pointer whitespace-nowrap px-2 py-0.5 hover:text-gray-500 dark:text-gray-300 dark:hover:text-gray-100\" href=\"/login\">Log In</a></li> <li data-svelte-h=\"svelte-3jq805\"><a class=\"whitespace-nowrap rounded-full border border-transparent bg-gray-900 px-3 py-1 leading-none text-white hover:border-black hover:bg-white hover:text-black\" href=\"/join\">Sign Up</a></li></ul></nav></div></header></div>    <div class=\"SVELTE_HYDRATER contents\" data-target=\"SSOBanner\" data-props=\"{}\"></div>  <main class=\"flex flex-1 flex-col\"> <div class=\"SVELTE_HYDRATER contents\" data-target=\"ModelHeader\" data-props=\"{&quot;activeTab&quot;:&quot;modelCard&quot;,&quot;author&quot;:{&quot;_id&quot;:&quot;67cb6bcf560c3dcbb1a9c8b6&quot;,&quot;avatarUrl&quot;:&quot;https://cdn-avatars.huggingface.co/v1/production/uploads/6573a9fe769f3ee9bdf4d9c7/MfBxEGubvNKGKnWcmR_Cu.png&quot;,&quot;fullname&quot;:&quot;Cisco Foundation AI&quot;,&quot;name&quot;:&quot;fdtn-ai&quot;,&quot;type&quot;:&quot;org&quot;,&quot;isHf&quot;:false,&quot;isHfAdmin&quot;:false,&quot;isMod&quot;:false,&quot;plan&quot;:&quot;team&quot;,&quot;followerCount&quot;:510,&quot;isUserFollowing&quot;:false},&quot;canReadRepoSettings&quot;:false,&quot;canWriteRepoContent&quot;:false,&quot;canDisable&quot;:false,&quot;model&quot;:{&quot;author&quot;:&quot;fdtn-ai&quot;,&quot;cardData&quot;:{&quot;base_model&quot;:[&quot;meta-llama/Llama-3.1-8B&quot;],&quot;language&quot;:[&quot;en&quot;],&quot;library_name&quot;:&quot;transformers&quot;,&quot;license&quot;:&quot;apache-2.0&quot;,&quot;pipeline_tag&quot;:&quot;text-generation&quot;,&quot;tags&quot;:[&quot;security&quot;]},&quot;cardExists&quot;:true,&quot;config&quot;:{&quot;architectures&quot;:[&quot;LlamaForCausalLM&quot;],&quot;model_type&quot;:&quot;llama&quot;,&quot;tokenizer_config&quot;:{&quot;bos_token&quot;:&quot;&lt;|begin_of_text|>&quot;,&quot;eos_token&quot;:&quot;&lt;|end_of_text|>&quot;,&quot;pad_token&quot;:&quot;&lt;|end_of_text|>&quot;}},&quot;createdAt&quot;:&quot;2025-04-26T17:20:37.000Z&quot;,&quot;discussionsDisabled&quot;:false,&quot;discussionsSorting&quot;:&quot;recently-created&quot;,&quot;downloads&quot;:5992,&quot;downloadsAllTime&quot;:195598,&quot;id&quot;:&quot;fdtn-ai/Foundation-Sec-8B&quot;,&quot;isLikedByUser&quot;:false,&quot;availableInferenceProviders&quot;:[{&quot;provider&quot;:&quot;featherless-ai&quot;,&quot;modelStatus&quot;:&quot;live&quot;,&quot;providerStatus&quot;:&quot;live&quot;,&quot;providerId&quot;:&quot;fdtn-ai/Foundation-Sec-8B&quot;,&quot;task&quot;:&quot;text-generation&quot;,&quot;adapterWeightsPath&quot;:&quot;model-00001-of-00004.safetensors&quot;,&quot;isCheapestPricingOutput&quot;:false,&quot;isFastestThroughput&quot;:false,&quot;isModelAuthor&quot;:false}],&quot;showHuggingChatEntry&quot;:false,&quot;inference&quot;:&quot;warm&quot;,&quot;lastModified&quot;:&quot;2025-08-26T01:32:36.000Z&quot;,&quot;likes&quot;:296,&quot;pipeline_tag&quot;:&quot;text-generation&quot;,&quot;library_name&quot;:&quot;transformers&quot;,&quot;librariesOther&quot;:[],&quot;trackDownloads&quot;:true,&quot;model-index&quot;:null,&quot;private&quot;:false,&quot;repoType&quot;:&quot;model&quot;,&quot;gated&quot;:false,&quot;tags&quot;:[&quot;transformers&quot;,&quot;safetensors&quot;,&quot;llama&quot;,&quot;text-generation&quot;,&quot;security&quot;,&quot;en&quot;,&quot;arxiv:2504.21039&quot;,&quot;base_model:meta-llama/Llama-3.1-8B&quot;,&quot;base_model:finetune:meta-llama/Llama-3.1-8B&quot;,&quot;license:apache-2.0&quot;,&quot;text-generation-inference&quot;,&quot;endpoints_compatible&quot;,&quot;region:us&quot;],&quot;tag_objs&quot;:[{&quot;id&quot;:&quot;text-generation&quot;,&quot;label&quot;:&quot;Text Generation&quot;,&quot;type&quot;:&quot;pipeline_tag&quot;,&quot;subType&quot;:&quot;nlp&quot;},{&quot;id&quot;:&quot;transformers&quot;,&quot;label&quot;:&quot;Transformers&quot;,&quot;type&quot;:&quot;library&quot;},{&quot;id&quot;:&quot;safetensors&quot;,&quot;label&quot;:&quot;Safetensors&quot;,&quot;type&quot;:&quot;library&quot;},{&quot;id&quot;:&quot;en&quot;,&quot;label&quot;:&quot;English&quot;,&quot;type&quot;:&quot;language&quot;},{&quot;id&quot;:&quot;llama&quot;,&quot;label&quot;:&quot;llama&quot;,&quot;type&quot;:&quot;other&quot;,&quot;clickable&quot;:true},{&quot;id&quot;:&quot;security&quot;,&quot;label&quot;:&quot;security&quot;,&quot;type&quot;:&quot;other&quot;,&quot;clickable&quot;:true},{&quot;id&quot;:&quot;base_model:meta-llama/Llama-3.1-8B&quot;,&quot;label&quot;:&quot;base_model:meta-llama/Llama-3.1-8B&quot;,&quot;type&quot;:&quot;other&quot;,&quot;clickable&quot;:true},{&quot;id&quot;:&quot;base_model:finetune:meta-llama/Llama-3.1-8B&quot;,&quot;label&quot;:&quot;base_model:finetune:meta-llama/Llama-3.1-8B&quot;,&quot;type&quot;:&quot;other&quot;,&quot;clickable&quot;:true},{&quot;id&quot;:&quot;text-generation-inference&quot;,&q",
  "text_excerpt": "const guestTheme = document.cookie.match(/theme=(\\w+)/)?.[1]; document.documentElement.classList.toggle('dark', guestTheme === 'dark' || ( (!guestTheme || guestTheme === 'system') && window.matchMedia('(prefers-color-scheme: dark)').matches)); fdtn-ai/Foundation-Sec-8B \u00b7 Hugging Face ((window.plausible = window.plausible || function () { (plausible.q = plausible.q || []).push(arguments); }), (plausible.init = plausible.init || function (i) { plausible.o = i || {}; })); plausible.init({ customProperties: { loggedIn: \"false\", }, endpoint: \"/api/event\", }); window.hubConfig = {\"features\":{\"signupDisabled\":false},\"sshGitUrl\":\"git@hf.co\",\"moonHttpUrl\":\"https:\\/\\/huggingface.co\",\"captchaApiKey\":\"bd5f2066-93dc-4bdd-a64b-a24646ca3859\",\"datasetViewerPublicUrl\":\"https:\\/\\/datasets-server.huggingface.co\",\"stripePublicKey\":\"pk_live_x2tdjFXBCvXo2FFmMybezpeM00J6gPCAAc\",\"environment\":\"production\",\"userAgent\":\"HuggingFace (production)\",\"spacesIframeDomain\":\"hf.space\",\"spacesApiUrl\":\"https:\\/\\/api.hf.space\",\"logoDev\":{\"apiUrl\":\"https:\\/\\/img.logo.dev\\/\",\"apiKey\":\"pk_UHS2HZOeRnaSOdDp7jbd5w\"}}; window.requestId = \"Root=1-69b3acd3-2bcdf2e64c38fd2311af04c0\"; window.featureFlags = {}; Hugging Face Models Datasets Spaces Buckets new Docs Enterprise Pricing Log In Sign Up &quot;,&quot;eos_token&quot;:&quot;&lt;|end_of_text|>&quot;,&quot;pad_token&quot;:&quot;&lt;|end_of_text|>&quot;}},&quot;createdAt&quot;:&quot;2025-04-26T17:20:37.000Z&quot;,&quot;discussionsDisabled&quot;:false,&quot;discussionsSorting&quot;:&quot;recently-created&quot;,&quot;downloads&quot;:5992,&quot;downloadsAllTime&quot;:195598,&quot;id&quot;:&quot;fdtn-ai/Foundation-Sec-8B&quot;,&quot;isLikedByUser&quot;:false,&quot;availableInferenceProviders&quot;:[{&quot;provider&quot;:&quot;featherless-ai&quot;,&quot;modelStatus&quot;:&quot;live&quot;,&quot;providerStatus&quot;:&quot;live&quot;,&quot;providerId&quot;:&quot;fdtn-ai/Foundation-Sec-8B&quot;,&quot;task&quot;:&quot;text-generation&quot;,&quot;adapterWeightsPath&quot;:&quot;model-00001-of-00004.safetensors&quot;,&quot;isCheapestPricingOutput&quot;:false,&quot;isFastestThroughput&quot;:false,&quot;isModelAuthor&quot;:false}],&quot;showHuggingChatEntry&quot;:false,&quot;inference&quot;:&quot;warm&quot;,&quot;lastModified&quot;:&quot;2025-08-26T01:32:36.000Z&quot;,&quot;likes&quot;:296,&quot;pipeline_tag&quot;:&quot;text-generation&quot;,&quot;library_name&quot;:&quot;transformers&quot;,&quot;librariesOther&quot;:[],&quot;trackDownloads&quot;:true,&quot;model-index&quot;:null,&quot;private&quot;:false,&quot;repoType&quot;:&quot;model&quot;,&quot;gated&quot;:false,&quot;tags&quot;:[&quot;transformers&quot;,&quot;safetensors&quot;,&quot;llama&quot;,&quot;text-generation&quot;,&quot;security&quot;,&quot;en&quot;,&quot;arxiv:2504.21039&quot;,&quot;base_model:meta-llama/Llama-3.1-8B&quot;,&quot;base_model:finetune:meta-llama/Llama-3.1-8B&quot;,&quot;license:apache-2.0&quot;,&quot;text-generation-inference&quot;,&quot;endpoints_compatible&quot;,&quot;region:us&quot;],&quot;tag_objs&quot;:[{&quot;id&quot;:&quot;text-generation&quot;,&quot;label&quot;:&quot;Text Generation&quot;,&quot;type&quot;:&quot;pipeline_tag&quot;,&quot;subType&quot;:&quot;nlp&quot;},{&quot;id&quot;:&quot;transformers&quot;,&quot;label&quot;:&quot;Transformers&quot;,&quot;type&quot;:&quot;library&quot;},{&quot;id&quot;:&quot;safetensors&quot;,&quot;label&quot;:&quot;Safetensors&quot;,&quot;type&quot;:&quot;library&quot;},{&quot;id&quot;:&quot;en&quot;,&quot;label&quot;:&quot;English&quot;,&quot;type&quot;:&quot;language&quot;},{&quot;id&quot;:&quot;llama&quot;,&quot;label&quot;:&quot;llama&quot;,&quot;type&quot;:&quot;other&quot;,&quot;clickable&quot;:true},{&quot;id&quot;:&quot;security&quot;,&quot;label&quot;:&quot;security&quot;,&quot;type&quot;:&quot;other&quot;,&quot;clickable&quot;:true},{&quot;id&quot;:&quot;base_model:meta-llama/Llama-3.1-8B&quot;,&quot;label&quot;:&quot;base_model:meta-llama/Llama-3.1-8B&quot;,&quot;type&quot;:&quot;other&quot;,&quot;clickable&quot;:true},{&quot;id&quot;:&quot;base_model:finetune:meta-llama/Llama-3.1-8B&quot;,&quot;label&quot;:&quot;base_model:finetune:meta-llama/Llama-3.1-8B&quot;,&quot;type&quot;:&quot;other&quot;,&quot;clickable&quot;:true},{&quot;id&quot;:&quot;text-generation-inference&quot;,&q",
  "truncated": true,
  "insecure_tls_retry_used": false,
  "timestamp": "2026-03-13T06:21:07.285564+00:00"
}
result

Input:
{}
Result:
{
  "url": "https://huggingface.co/segolilylabs/Lily-Cybersecurity-7B-v0.2",
  "final_url": "https://huggingface.co/segolilylabs/Lily-Cybersecurity-7B-v0.2",
  "status_code": 200,
  "content_type": "text/html; charset=utf-8",
  "title": "segolilylabs/Lily-Cybersecurity-7B-v0.2 \u00b7 Hugging Face",
  "html_char_count": 132420,
  "html": "<!doctype html>\n<html class=\"\">\n\t<head>\n\t\t<meta charset=\"utf-8\" />\n\n\t\t<meta name=\"viewport\" content=\"width=device-width, initial-scale=1.0, user-scalable=no\" />\n\n\t\t<meta name=\"description\" content=\"We\u2019re on a journey to advance and democratize artificial intelligence through open source and open science.\" />\n\n\t\t<meta property=\"fb:app_id\" content=\"1321688464574422\" />\n\n\t\t<meta name=\"twitter:card\" content=\"summary_large_image\" />\n\n\t\t<meta name=\"twitter:site\" content=\"@huggingface\" />\n\n\t\t<meta name=\"twitter:image\" content=\"https://cdn-thumbnails.huggingface.co/social-thumbnails/models/segolilylabs/Lily-Cybersecurity-7B-v0.2.png\" />\n\n\t\t<meta property=\"og:title\" content=\"segolilylabs/Lily-Cybersecurity-7B-v0.2 \u00b7 Hugging Face\" />\n\n\t\t<meta property=\"og:description\" content=\"We\u2019re on a journey to advance and democratize artificial intelligence through open source and open science.\" />\n\n\t\t<meta property=\"og:type\" content=\"website\" />\n\n\t\t<meta property=\"og:url\" content=\"https://huggingface.co/segolilylabs/Lily-Cybersecurity-7B-v0.2\" />\n\n\t\t<meta property=\"og:image\" content=\"https://cdn-thumbnails.huggingface.co/social-thumbnails/models/segolilylabs/Lily-Cybersecurity-7B-v0.2.png\" />\n\n\t\t<link rel=\"stylesheet\" href=\"/front/build/kube-1114502/style.css\" />\n\n\t\t<link rel=\"preconnect\" href=\"https://fonts.gstatic.com\" />\n\n\t\t<link\n\t\t\thref=\"https://fonts.googleapis.com/css2?family=Source+Sans+Pro:ital,wght@0,200;0,300;0,400;0,600;0,700;1,200;1,300;1,400;1,600;1,700&display=swap\"\n\t\t\trel=\"stylesheet\"\n\t\t/>\n\n\t\t<link\n\t\t\thref=\"https://fonts.googleapis.com/css2?family=IBM+Plex+Mono:wght@400;600;700&display=swap\"\n\t\t\trel=\"stylesheet\"\n\t\t/>\n\n\t\t<link\n\t\t\trel=\"preload\"\n\t\t\thref=\"https://cdnjs.cloudflare.com/ajax/libs/KaTeX/0.12.0/katex.min.css\"\n\t\t\tas=\"style\"\n\t\t\tonload=\"\n\t\t\t\tthis.onload = null;\n\t\t\t\tthis.rel = 'stylesheet';\n\t\t\t\"\n\t\t/>\n\n\t\t<noscript>\n\t\t\t<link rel=\"stylesheet\" href=\"https://cdnjs.cloudflare.com/ajax/libs/KaTeX/0.12.0/katex.min.css\" />\n\t\t</noscript>\n\t\t<script>const guestTheme = document.cookie.match(/theme=(\\w+)/)?.[1]; document.documentElement.classList.toggle('dark', guestTheme === 'dark' || ( (!guestTheme || guestTheme === 'system') && window.matchMedia('(prefers-color-scheme: dark)').matches));</script>\n<link rel=\"canonical\" href=\"https://huggingface.co/segolilylabs/Lily-Cybersecurity-7B-v0.2\">  \n\t\t<title>segolilylabs/Lily-Cybersecurity-7B-v0.2 \u00b7 Hugging Face</title>\n\n\t\t<script defer src=\"/js/script.js\"></script>\n\n\t\t<script>\n\t\t\t((window.plausible =\n\t\t\t\twindow.plausible\n\t\t\t\t|| function () {\n\t\t\t\t\t(plausible.q = plausible.q || []).push(arguments);\n\t\t\t\t}),\n\t\t\t\t(plausible.init =\n\t\t\t\t\tplausible.init\n\t\t\t\t\t|| function (i) {\n\t\t\t\t\t\tplausible.o = i || {};\n\t\t\t\t\t}));\n\t\t\tplausible.init({\n\t\t\t\tcustomProperties: {\n\t\t\t\t\tloggedIn: \"false\",\n\t\t\t\t},\n\t\t\t\tendpoint: \"/api/event\",\n\t\t\t});\n\t\t</script>\n\n\t\t<script>\n\t\t\twindow.hubConfig = {\"features\":{\"signupDisabled\":false},\"sshGitUrl\":\"git@hf.co\",\"moonHttpUrl\":\"https:\\/\\/huggingface.co\",\"captchaApiKey\":\"bd5f2066-93dc-4bdd-a64b-a24646ca3859\",\"datasetViewerPublicUrl\":\"https:\\/\\/datasets-server.huggingface.co\",\"stripePublicKey\":\"pk_live_x2tdjFXBCvXo2FFmMybezpeM00J6gPCAAc\",\"environment\":\"production\",\"userAgent\":\"HuggingFace (production)\",\"spacesIframeDomain\":\"hf.space\",\"spacesApiUrl\":\"https:\\/\\/api.hf.space\",\"logoDev\":{\"apiUrl\":\"https:\\/\\/img.logo.dev\\/\",\"apiKey\":\"pk_UHS2HZOeRnaSOdDp7jbd5w\"}};\n\t\t\twindow.requestId = \"Root=1-69b3acd3-63d253ed0c6d5901783917be\";\n\t\t\twindow.featureFlags = {};\n\t\t</script>\n\t\t<script type=\"text/javascript\" src=\"https://de5282c3ca0c.edge.sdk.awswaf.com/de5282c3ca0c/526cf06acb0d/challenge.js\" defer></script> \n\t</head>\n\t<body class=\"flex flex-col min-h-dvh bg-white dark:bg-gray-950 text-black ModelPage\">\n\t\t<div class=\"flex min-h-dvh flex-col\"><div class=\"SVELTE_HYDRATER contents\" data-target=\"DeviceProvider\" data-props=\"{}\"></div> <div class=\"SVELTE_HYDRATER contents\" data-target=\"SystemThemeMonitor\" data-props=\"{&quot;isLoggedIn&quot;:false}\"></div> <div class=\"SVELTE_HYDRATER contents\" data-target=\"MainHeader\" data-props=\"{&quot;classNames&quot;:&quot;&quot;,&quot;isWide&quot;:false,&quot;isZh&quot;:false,&quot;isPro&quot;:false}\"><header class=\"border-b border-gray-100 \"><div class=\"w-full px-4 container flex h-16 items-center\"><div class=\"flex flex-1 items-center\"><a class=\"mr-5 flex flex-none items-center lg:mr-6\" href=\"/\" data-svelte-h=\"svelte-1otezr5\"><img alt=\"Hugging Face's logo\" class=\"w-7 md:mr-2\" src=\"/front/assets/huggingface_logo-noborder.svg\"> <span class=\"hidden whitespace-nowrap text-lg font-bold md:block\">Hugging Face</span></a> <div class=\"relative flex-1 lg:max-w-sm mr-2 sm:mr-4 md:mr-3 xl:mr-6\"><input autocomplete=\"off\" class=\"w-full dark:bg-gray-950 pl-8 form-input-alt h-9 pr-3 focus:shadow-xl \" name=\"\" placeholder=\"Search models, datasets, users...\"   spellcheck=\"false\" type=\"text\" value=\"\"> <svg class=\"absolute left-2.5 text-gray-400 top-1/2 transform -translate-y-1/2\" xmlns=\"http://www.w3.org/2000/svg\" xmlns:xlink=\"http://www.w3.org/1999/xlink\" aria-hidden=\"true\" focusable=\"false\" role=\"img\" width=\"1em\" height=\"1em\" preserveAspectRatio=\"xMidYMid meet\" viewBox=\"0 0 32 32\"><path d=\"M30 28.59L22.45 21A11 11 0 1 0 21 22.45L28.59 30zM5 14a9 9 0 1 1 9 9a9 9 0 0 1-9-9z\" fill=\"currentColor\"></path></svg> </div> <div class=\"flex flex-none items-center justify-center p-0.5 place-self-stretch lg:hidden\"><button class=\"relative z-40 flex h-6 w-8 items-center justify-center\" type=\"button\"><svg width=\"1em\" height=\"1em\" viewBox=\"0 0 10 10\" class=\"text-xl\" xmlns=\"http://www.w3.org/2000/svg\" xmlns:xlink=\"http://www.w3.org/1999/xlink\" aria-hidden=\"true\" focusable=\"false\" role=\"img\" preserveAspectRatio=\"xMidYMid meet\" fill=\"currentColor\"><path fill-rule=\"evenodd\" clip-rule=\"evenodd\" d=\"M1.65039 2.9999C1.65039 2.8066 1.80709 2.6499 2.00039 2.6499H8.00039C8.19369 2.6499 8.35039 2.8066 8.35039 2.9999C8.35039 3.1932 8.19369 3.3499 8.00039 3.3499H2.00039C1.80709 3.3499 1.65039 3.1932 1.65039 2.9999ZM1.65039 4.9999C1.65039 4.8066 1.80709 4.6499 2.00039 4.6499H8.00039C8.19369 4.6499 8.35039 4.8066 8.35039 4.9999C8.35039 5.1932 8.19369 5.3499 8.00039 5.3499H2.00039C1.80709 5.3499 1.65039 5.1932 1.65039 4.9999ZM2.00039 6.6499C1.80709 6.6499 1.65039 6.8066 1.65039 6.9999C1.65039 7.1932 1.80709 7.3499 2.00039 7.3499H8.00039C8.19369 7.3499 8.35039 7.1932 8.35039 6.9999C8.35039 6.8066 8.19369 6.6499 8.00039 6.6499H2.00039Z\"></path></svg> </button> </div></div> <nav aria-label=\"Main\" class=\"ml-auto hidden lg:block\"><ul class=\"flex items-center gap-x-1 2xl:gap-x-2\"><li class=\"hover:text-indigo-700\"><a class=\"group flex items-center px-2 py-0.5 dark:text-gray-300 dark:hover:text-gray-100\" href=\"/models\"><svg class=\"mr-1.5 text-gray-400 group-hover:text-indigo-500\" style=\"\" xmlns=\"http://www.w3.org/2000/svg\" xmlns:xlink=\"http://www.w3.org/1999/xlink\" aria-hidden=\"true\" focusable=\"false\" role=\"img\" width=\"1em\" height=\"1em\" preserveAspectRatio=\"xMidYMid meet\" viewBox=\"0 0 24 24\"><path class=\"uim-quaternary\" d=\"M20.23 7.24L12 12L3.77 7.24a1.98 1.98 0 0 1 .7-.71L11 2.76c.62-.35 1.38-.35 2 0l6.53 3.77c.29.173.531.418.7.71z\" opacity=\".25\" fill=\"currentColor\"></path><path class=\"uim-tertiary\" d=\"M12 12v9.5a2.09 2.09 0 0 1-.91-.21L4.5 17.48a2.003 2.003 0 0 1-1-1.73v-7.5a2.06 2.06 0 0 1 .27-1.01L12 12z\" opacity=\".5\" fill=\"currentColor\"></path><path class=\"uim-primary\" d=\"M20.5 8.25v7.5a2.003 2.003 0 0 1-1 1.73l-6.62 3.82c-.275.13-.576.198-.88.2V12l8.23-4.76c.175.308.268.656.27 1.01z\" fill=\"currentColor\"></path></svg> Models </a> </li><li class=\"hover:text-red-700\"><a class=\"group flex items-center px-2 py-0.5 dark:text-gray-300 dark:hover:text-gray-100\" href=\"/datasets\"><svg class=\"mr-1.5 text-gray-400 group-hover:text-red-500\" style=\"\" xmlns=\"http://www.w3.org/2000/svg\" xmlns:xlink=\"http://www.w3.org/1999/xlink\" aria-hidden=\"true\" focusable=\"false\" role=\"img\" width=\"1em\" height=\"1em\" preserveAspectRatio=\"xMidYMid meet\" viewBox=\"0 0 25 25\"><ellipse cx=\"12.5\" cy=\"5\" fill=\"currentColor\" fill-opacity=\"0.25\" rx=\"7.5\" ry=\"2\"></ellipse><path d=\"M12.5 15C16.6421 15 20 14.1046 20 13V20C20 21.1046 16.6421 22 12.5 22C8.35786 22 5 21.1046 5 20V13C5 14.1046 8.35786 15 12.5 15Z\" fill=\"currentColor\" opacity=\"0.5\"></path><path d=\"M12.5 7C16.6421 7 20 6.10457 20 5V11.5C20 12.6046 16.6421 13.5 12.5 13.5C8.35786 13.5 5 12.6046 5 11.5V5C5 6.10457 8.35786 7 12.5 7Z\" fill=\"currentColor\" opacity=\"0.5\"></path><path d=\"M5.23628 12C5.08204 12.1598 5 12.8273 5 13C5 14.1046 8.35786 15 12.5 15C16.6421 15 20 14.1046 20 13C20 12.8273 19.918 12.1598 19.7637 12C18.9311 12.8626 15.9947 13.5 12.5 13.5C9.0053 13.5 6.06886 12.8626 5.23628 12Z\" fill=\"currentColor\"></path></svg> Datasets </a> </li><li class=\"hover:text-blue-700\"><a class=\"group flex items-center px-2 py-0.5 dark:text-gray-300 dark:hover:text-gray-100\" href=\"/spaces\"><svg class=\"mr-1.5 text-gray-400 group-hover:text-blue-500\" xmlns=\"http://www.w3.org/2000/svg\" xmlns:xlink=\"http://www.w3.org/1999/xlink\" aria-hidden=\"true\" focusable=\"false\" role=\"img\" width=\"1em\" height=\"1em\" viewBox=\"0 0 25 25\"><path opacity=\".5\" d=\"M6.016 14.674v4.31h4.31v-4.31h-4.31ZM14.674 14.674v4.31h4.31v-4.31h-4.31ZM6.016 6.016v4.31h4.31v-4.31h-4.31Z\" fill=\"currentColor\"></path><path opacity=\".75\" fill-rule=\"evenodd\" clip-rule=\"evenodd\" d=\"M3 4.914C3 3.857 3.857 3 4.914 3h6.514c.884 0 1.628.6 1.848 1.414a5.171 5.171 0 0 1 7.31 7.31c.815.22 1.414.964 1.414 1.848v6.514A1.914 1.914 0 0 1 20.086 22H4.914A1.914 1.914 0 0 1 3 20.086V4.914Zm3.016 1.102v4.31h4.31v-4.31h-4.31Zm0 12.968v-4.31h4.31v4.31h-4.31Zm8.658 0v-4.31h4.31v4.31h-4.31Zm0-10.813a2.155 2.155 0 1 1 4.31 0 2.155 2.155 0 0 1-4.31 0Z\" fill=\"currentColor\"></path><path opacity=\".25\" d=\"M16.829 6.016a2.155 2.155 0 1 0 0 4.31 2.155 2.155 0 0 0 0-4.31Z\" fill=\"currentColor\"></path></svg> Spaces </a> </li><li class=\"hover:text-blue-800 dark:text-blue-400 dark:hover:text-blue-300 max-xl:hidden\"><a class=\"group flex items-center px-2 py-0.5 dark:text-gray-300 dark:hover:text-gray-100\" href=\"/storage\"><svg class=\"mr-1.5 text-gray-400 text-blue-600! dark:text-blue-500!\" xmlns=\"http://www.w3.org/2000/svg\" aria-hidden=\"true\" focusable=\"false\" role=\"img\" width=\"1em\" height=\"1em\" preserveAspectRatio=\"xMidYMid meet\" viewBox=\"0 0 48 48\" fill=\"none\"><path opacity=\"0.25\" d=\"M36 4H12C7.58172 4 4 7.58172 4 12V36C4 40.4183 7.58172 44 12 44H36C40.4183 44 44 40.4183 44 36V12C44 7.58172 40.4183 4 36 4Z\" fill=\"currentColor\"></path><path opacity=\"0.5\" d=\"M31 11H17C13.6863 11 11 13.6863 11 17V31C11 34.3137 13.6863 37 17 37H31C34.3137 37 37 34.3137 37 31V17C37 13.6863 34.3137 11 31 11Z\" fill=\"currentColor\"></path><path d=\"M27 18H21C19.3431 18 18 19.3431 18 21V27C18 28.6569 19.3431 30 21 30H27C28.6569 30 30 28.6569 30 27V21C30 19.3431 28.6569 18 27 18Z\" fill=\"currentColor\"></path></svg> Buckets <span class=\"ml-1.5 translate-y-px rounded bg-blue-600/15 px-1 py-px text-[.65rem] font-bold uppercase leading-tight text-blue-600 dark:bg-blue-500/20 dark:text-blue-300\" data-svelte-h=\"svelte-qvhwyw\">new</span></a> </li><li class=\"hover:text-yellow-700\"><a class=\"group flex items-center px-2 py-0.5 dark:text-gray-300 dark:hover:text-gray-100\" href=\"/docs\"><svg xmlns=\"http://www.w3.org/2000/svg\" xmlns:xlink=\"http://www.w3.org/1999/xlink\" aria-hidden=\"true\" role=\"img\" class=\"mr-1.5 text-gray-400 group-hover:text-yellow-500\" width=\"1em\" height=\"1em\" preserveAspectRatio=\"xMidYMid meet\" viewBox=\"0 0 16 16\"><path d=\"m2.28 3.7-.3.16a.67.67 0 0 0-.34.58v8.73l.01.04.02.07.01.04.03.06.02.04.02.03.04.06.05.05.04.04.06.04.06.04.08.04.08.02h.05l.07.02h.11l.04-.01.07-.02.03-.01.07-.03.22-.12a5.33 5.33 0 0 1 5.15.1.67.67 0 0 0 .66 0 5.33 5.33 0 0 1 5.33 0 .67.67 0 0 0 1-.58V4.36a.67.67 0 0 0-.34-.5l-.3-.17v7.78a.63.63 0 0 1-.87.59 4.9 4.9 0 0 0-4.35.35l-.65.39a.29.29 0 0 1-.15.04.29.29 0 0 1-.16-.04l-.65-.4a4.9 4.9 0 0 0-4.34-.34.63.63 0 0 1-.87-.59V3.7Z\" fill=\"currentColor\" class=\"dark:opacity-40\"></path><path fill-rule=\"evenodd\" clip-rule=\"evenodd\" d=\"M8 3.1a5.99 5.99 0 0 0-5.3-.43.66.66 0 0 0-.42.62v8.18c0 .45.46.76.87.59a4.9 4.9 0 0 1 4.34.35l.65.39c.05.03.1.04.16.04.05 0 .1-.01.15-.04l.65-.4a4.9 4.9 0 0 1 4.35-.34.63.63 0 0 0 .86-.59V3.3a.67.67 0 0 0-.41-.62 5.99 5.99 0 0 0-5.3.43l-.3.17L8 3.1Zm.73 1.87a.43.43 0 1 0-.86 0v5.48a.43.43 0 0 0 .86 0V4.97Z\" fill=\"currentColor\" class=\"opacity-40 dark:opacity-100\"></path><path d=\"M8.73 4.97a.43.43 0 1 0-.86 0v5.48a.43.43 0 1 0 .86 0V4.96Z\" fill=\"currentColor\" class=\"dark:opacity-40\"></path></svg> Docs </a> </li><li class=\"hover:text-black dark:hover:text-white max-2xl:hidden\"><a class=\"group flex items-center px-2 py-0.5 dark:text-gray-300 dark:hover:text-gray-100\" href=\"/enterprise\"><svg class=\"mr-1.5 text-gray-400 group-hover:text-black dark:group-hover:text-white\" xmlns=\"http://www.w3.org/2000/svg\" fill=\"none\" aria-hidden=\"true\" focusable=\"false\" role=\"img\" width=\"1em\" height=\"1em\" preserveAspectRatio=\"xMidYMid meet\" viewBox=\"0 0 12 12\"><path fill-rule=\"evenodd\" clip-rule=\"evenodd\" d=\"M4.9 1.35a3.16 3.16 0 0 0-2.8 2.07L.37 8.58C0 9.71.7 10.65 1.86 10.65H7.3a3.2 3.2 0 0 0 2.84-2.07l1.67-5.16c.36-1.13-.3-2.07-1.46-2.07H4.91Zm.4 2.07L3.57 8.47h3.57l.36-1.12H5.4l.28-.91h1.75l.4-1.1H6.07l.3-.83h2l.36-1.1H5.27h.04Z\" fill=\"currentColor\"></path></svg> Enterprise </a> </li> <li data-svelte-h=\"svelte-1gnwgit\"><a class=\"group flex items-center px-2 py-0.5 dark:text-gray-300 dark:hover:text-gray-100\" href=\"/pricing\">Pricing</a></li> <li><div class=\"relative group\"> <button class=\"px-2 py-0.5 hover:text-gray-500 dark:hover:text-gray-600 flex items-center \" type=\"button\"> <svg class=\" text-gray-500 w-5 group-hover:text-gray-400 dark:text-gray-300 dark:group-hover:text-gray-100\" xmlns=\"http://www.w3.org/2000/svg\" xmlns:xlink=\"http://www.w3.org/1999/xlink\" aria-hidden=\"true\" focusable=\"false\" role=\"img\" width=\"1em\" height=\"1em\" viewBox=\"0 0 32 18\" preserveAspectRatio=\"xMidYMid meet\"><path fill-rule=\"evenodd\" clip-rule=\"evenodd\" d=\"M14.4504 3.30221C14.4504 2.836 14.8284 2.45807 15.2946 2.45807H28.4933C28.9595 2.45807 29.3374 2.836 29.3374 3.30221C29.3374 3.76842 28.9595 4.14635 28.4933 4.14635H15.2946C14.8284 4.14635 14.4504 3.76842 14.4504 3.30221Z\" fill=\"currentColor\"></path><path fill-rule=\"evenodd\" clip-rule=\"evenodd\" d=\"M14.4504 9.00002C14.4504 8.53382 14.8284 8.15588 15.2946 8.15588H28.4933C28.9595 8.15588 29.3374 8.53382 29.3374 9.00002C29.3374 9.46623 28.9595 9.84417 28.4933 9.84417H15.2946C14.8284 9.84417 14.4504 9.46623 14.4504 9.00002Z\" fill=\"currentColor\"></path><path fill-rule=\"evenodd\" clip-rule=\"evenodd\" d=\"M14.4504 14.6978C14.4504 14.2316 14.8284 13.8537 15.2946 13.8537H28.4933C28.9595 13.8537 29.3374 14.2316 29.3374 14.6978C29.3374 15.164 28.9595 15.542 28.4933 15.542H15.2946C14.8284 15.542 14.4504 15.164 14.4504 14.6978Z\" fill=\"currentColor\"></path><path fill-rule=\"evenodd\" clip-rule=\"evenodd\" d=\"M1.94549 6.87377C2.27514 6.54411 2.80962 6.54411 3.13928 6.87377L6.23458 9.96907L9.32988 6.87377C9.65954 6.54411 10.194 6.54411 10.5237 6.87377C10.8533 7.20343 10.8533 7.73791 10.5237 8.06756L6.23458 12.3567L1.94549 8.06756C1.61583 7.73791 1.61583 7.20343 1.94549 6.87377Z\" fill=\"currentColor\"></path></svg>  </button>   </div></li> <li data-svelte-h=\"svelte-vattrg\"><hr class=\"h-5 w-0.5 border-none bg-gray-100 dark:bg-gray-800\"></li> <li data-svelte-h=\"svelte-8rorfs\"><a class=\"block cursor-pointer whitespace-nowrap px-2 py-0.5 hover:text-gray-500 dark:text-gray-300 dark:hover:text-gray-100\" href=\"/login\">Log In</a></li> <li data-svelte-h=\"svelte-3jq805\"><a class=\"whitespace-nowrap rounded-full border border-transparent bg-gray-900 px-3 py-1 leading-none text-white hover:border-black hover:bg-white hover:text-black\" href=\"/join\">Sign Up</a></li></ul></nav></div></header></div>    <div class=\"SVELTE_HYDRATER contents\" data-target=\"SSOBanner\" data-props=\"{}\"></div>  <main class=\"flex flex-1 flex-col\"> <div class=\"SVELTE_HYDRATER contents\" data-target=\"ModelHeader\" data-props=\"{&quot;activeTab&quot;:&quot;modelCard&quot;,&quot;author&quot;:{&quot;_id&quot;:&quot;65aada1a23a4f1b4ecd41fa8&quot;,&quot;avatarUrl&quot;:&quot;https://cdn-avatars.huggingface.co/v1/production/uploads/64c71c1997019db5ddefba6a/HHWmIZNih8LgCqYb89hW-.png&quot;,&quot;fullname&quot;:&quot;Sego Lily Labs&quot;,&quot;name&quot;:&quot;segolilylabs&quot;,&quot;type&quot;:&quot;org&quot;,&quot;isHf&quot;:false,&quot;isHfAdmin&quot;:false,&quot;isMod&quot;:false,&quot;followerCount&quot;:55,&quot;isUserFollowing&quot;:false},&quot;canReadRepoSettings&quot;:false,&quot;canWriteRepoContent&quot;:false,&quot;canDisable&quot;:false,&quot;model&quot;:{&quot;author&quot;:&quot;segolilylabs&quot;,&quot;cardData&quot;:{&quot;license&quot;:&quot;apache-2.0&quot;,&quot;base_model&quot;:&quot;mistralai/Mistral-7B-Instruct-v0.2&quot;,&quot;language&quot;:[&quot;en&quot;],&quot;tags&quot;:[&quot;cybersecurity&quot;,&quot;cyber security&quot;,&quot;hacking&quot;,&quot;mistral&quot;,&quot;instruct&quot;,&quot;finetune&quot;]},&quot;cardExists&quot;:true,&quot;config&quot;:{&quot;architectures&quot;:[&quot;MistralForCausalLM&quot;],&quot;model_type&quot;:&quot;mistral&quot;,&quot;tokenizer_config&quot;:{&quot;bos_token&quot;:&quot;&lt;s>&quot;,&quot;chat_template&quot;:&quot;{{ bos_token }}{% for message in messages %}{% if (message['role'] == 'user') != (loop.index0 % 2 == 0) %}{{ raise_exception('Conversation roles must alternate user/assistant/user/assistant/...') }}{% endif %}{% if message['role'] == 'user' %}{{ '[INST] ' + message['content'] + ' [/INST]' }}{% elif message['role'] == 'assistant' %}{{ message['content'] + eos_token}}{% else %}{{ raise_exception('Only user and assistant roles are supported!') }}{% endif %}{% endfor %}&quot;,&quot;eos_token&quot;:&quot;&lt;/s>&quot;,&quot;pad_token&quot;:&quot;&lt;/s>&quot;,&quot;unk_token&quot;:&quot;&lt;unk>&quot;,&quot;use_default_system_prompt&quot;:false}},&quot;createdAt&quot;:&quot;2024-01-11T22:46:37.000Z&quot;,&quot;discussionsDisabled&quot;:false,&quot;discussionsSorting&quot;:&quot;recently-created&quot;,&quot;downloads&quot;:491,&quot;downloadsAllTime&quot;:21449,&quot;id&quot;:&quot;segolilylabs/Lily-Cybersecurity-7B-v0.2&quot;,&quot;isLikedByUser&quot;:false,&quot;availableInferenceProviders&quot;:[],&quot;showHuggingChatEntry&quot;:false,&quot;inference&quot;:&quot;&quot;,&quot;lastModified&quot;:&quot;2024-01-22T21:46:18.000Z&quot;,&quot;likes&quot;:133,&quot;pipeline_tag&quot;:&quot;text-generation&quot;,&quot;library_name&quot;:&quot;transformers&quot;,&quot;librariesOther&quot;:[],&quot;trackDownloads&quot;:true,&quot;model-index&quot;:null,&quot;private&quot;:false,&quot;repoType&quot;:&quot;model&quot;,&quot;gated&quot;:false,&quot;tags&quot;:[&quot;transformers&quot;,&quot;safetensors&quot;,&quot;mistral&quot;,&quot;text-generation&quot;,&quot;cybersecurity&quot;,&quot;cyber security&quot;,&quot;hacking&quot;,&quot;instruct&quot;,&quot;finetune&quot;,&quot;conversational&quot;,&quot;en&quot;,&quot;base_model:mistralai/Mistral-7B-Instruct-v0.2&quot;,&quot;base_model:finetune:mistralai/Mistral-7B-Instruct-v0.2&quot;,&quot;license:apache-2.0&quot;,&quot;text-generation-inference&quot;,&quot;endpoints_compatible&quot;,&quot;deploy:azure&quot;,&quot;region:us&quot;],&quot;tag_objs&quot;:[{&quot;id&quot;:&quot;text-generation&quot;,&quot;label&quot;:&quot;Text Generation&quot;,&quot;type&quot;:&quot;pipeline_tag&quot;,&quot;subType&quot;:&quot;nlp&quot;},{&quot;id&quot;:&quot;transformers&quot;,&quot;label&quot;:&quot;Transformers&quot;,&quot;type&quot;:&quot;library&quot;},{&quot;id&quot;:&quot;safetensors&quot;,&quot;label&quot;:&quot;Safetensors&quot;,&quot;type&quot;:&quot;library&quot;},{&quot;id&quot;:&quot;en&quot;,&quot;label&quot;:&quot;English&quot;,&quot;type&quot;:&quot;language&quot;},{&quot;id&quot;:&quot;mistral&quot;,&quot;label&quot;:&quot;mistral&quot;,&quot;type&quot;:&quot;other&quot;,&quot;clickable&quot;:true},{&quot;id&quot;:&quot;cybersecurity&quot;,&quot;label&quot;:&quot;cybersecurity&quot;,&quot;type&quot;:&quot;other&quot;,&quot;clickable&quot;:true},{&quot;id&quot;:&quot;cyber security&quot;,&quot;label&quot;:&quot;cyber security&q",
  "text_excerpt": "const guestTheme = document.cookie.match(/theme=(\\w+)/)?.[1]; document.documentElement.classList.toggle('dark', guestTheme === 'dark' || ( (!guestTheme || guestTheme === 'system') && window.matchMedia('(prefers-color-scheme: dark)').matches)); segolilylabs/Lily-Cybersecurity-7B-v0.2 \u00b7 Hugging Face ((window.plausible = window.plausible || function () { (plausible.q = plausible.q || []).push(arguments); }), (plausible.init = plausible.init || function (i) { plausible.o = i || {}; })); plausible.init({ customProperties: { loggedIn: \"false\", }, endpoint: \"/api/event\", }); window.hubConfig = {\"features\":{\"signupDisabled\":false},\"sshGitUrl\":\"git@hf.co\",\"moonHttpUrl\":\"https:\\/\\/huggingface.co\",\"captchaApiKey\":\"bd5f2066-93dc-4bdd-a64b-a24646ca3859\",\"datasetViewerPublicUrl\":\"https:\\/\\/datasets-server.huggingface.co\",\"stripePublicKey\":\"pk_live_x2tdjFXBCvXo2FFmMybezpeM00J6gPCAAc\",\"environment\":\"production\",\"userAgent\":\"HuggingFace (production)\",\"spacesIframeDomain\":\"hf.space\",\"spacesApiUrl\":\"https:\\/\\/api.hf.space\",\"logoDev\":{\"apiUrl\":\"https:\\/\\/img.logo.dev\\/\",\"apiKey\":\"pk_UHS2HZOeRnaSOdDp7jbd5w\"}}; window.requestId = \"Root=1-69b3acd3-63d253ed0c6d5901783917be\"; window.featureFlags = {}; Hugging Face Models Datasets Spaces Buckets new Docs Enterprise Pricing Log In Sign Up &quot;,&quot;chat_template&quot;:&quot;{{ bos_token }}{% for message in messages %}{% if (message['role'] == 'user') != (loop.index0 % 2 == 0) %}{{ raise_exception('Conversation roles must alternate user/assistant/user/assistant/...') }}{% endif %}{% if message['role'] == 'user' %}{{ '[INST] ' + message['content'] + ' [/INST]' }}{% elif message['role'] == 'assistant' %}{{ message['content'] + eos_token}}{% else %}{{ raise_exception('Only user and assistant roles are supported!') }}{% endif %}{% endfor %}&quot;,&quot;eos_token&quot;:&quot;&lt;/s>&quot;,&quot;pad_token&quot;:&quot;&lt;/s>&quot;,&quot;unk_token&quot;:&quot;&lt;unk>&quot;,&quot;use_default_system_prompt&quot;:false}},&quot;createdAt&quot;:&quot;2024-01-11T22:46:37.000Z&quot;,&quot;discussionsDisabled&quot;:false,&quot;discussionsSorting&quot;:&quot;recently-created&quot;,&quot;downloads&quot;:491,&quot;downloadsAllTime&quot;:21449,&quot;id&quot;:&quot;segolilylabs/Lily-Cybersecurity-7B-v0.2&quot;,&quot;isLikedByUser&quot;:false,&quot;availableInferenceProviders&quot;:[],&quot;showHuggingChatEntry&quot;:false,&quot;inference&quot;:&quot;&quot;,&quot;lastModified&quot;:&quot;2024-01-22T21:46:18.000Z&quot;,&quot;likes&quot;:133,&quot;pipeline_tag&quot;:&quot;text-generation&quot;,&quot;library_name&quot;:&quot;transformers&quot;,&quot;librariesOther&quot;:[],&quot;trackDownloads&quot;:true,&quot;model-index&quot;:null,&quot;private&quot;:false,&quot;repoType&quot;:&quot;model&quot;,&quot;gated&quot;:false,&quot;tags&quot;:[&quot;transformers&quot;,&quot;safetensors&quot;,&quot;mistral&quot;,&quot;text-generation&quot;,&quot;cybersecurity&quot;,&quot;cyber security&quot;,&quot;hacking&quot;,&quot;instruct&quot;,&quot;finetune&quot;,&quot;conversational&quot;,&quot;en&quot;,&quot;base_model:mistralai/Mistral-7B-Instruct-v0.2&quot;,&quot;base_model:finetune:mistralai/Mistral-7B-Instruct-v0.2&quot;,&quot;license:apache-2.0&quot;,&quot;text-generation-inference&quot;,&quot;endpoints_compatible&quot;,&quot;deploy:azure&quot;,&quot;region:us&quot;],&quot;tag_objs&quot;:[{&quot;id&quot;:&quot;text-generation&quot;,&quot;label&quot;:&quot;Text Generation&quot;,&quot;type&quot;:&quot;pipeline_tag&quot;,&quot;subType&quot;:&quot;nlp&quot;},{&quot;id&quot;:&quot;transformers&quot;,&quot;label&quot;:&quot;Transformers&quot;,&quot;type&quot;:&quot;library&quot;},{&quot;id&quot;:&quot;safetensors&quot;,&quot;label&quot;:&quot;Safetensors&quot;,&quot;type&quot;:&quot;library&quot;},{&quot;id&quot;:&quot;en&quot;,&quot;label&quot;:&quot;English&quot;,&quot;type&quot;:&quot;language&quot;},{&quot;id&quot;:&quot;mistral&quot;,&quot;label&quot;:&quot;mistral&quot;,&quot;type&quot;:&quot;other&quot;,&quot;clickable&quot;:true},{&quot;id&quot;:&quot;cybersecurity&quot;,&quot;label&quot;:&quot;cybersecurity&quot;,&quot;type&quot;:&quot;other&quot;,&quot;clickable&quot;:true},{&quot;id&quot;:&quot;cyber security&quot;,&quot;label&quot;:&quot;cyber security&q",
  "truncated": true,
  "insecure_tls_retry_used": false,
  "timestamp": "2026-03-13T06:21:07.600540+00:00"
}
result

Input:
{}
Result:
{
  "url": "https://huggingface.co/CyberNative/CyberBase-13b",
  "final_url": "https://huggingface.co/CyberNative/CyberBase-13b",
  "status_code": 200,
  "content_type": "text/html; charset=utf-8",
  "title": "CyberNative/CyberBase-13b \u00b7 Hugging Face",
  "html_char_count": 129944,
  "html": "<!doctype html>\n<html class=\"\">\n\t<head>\n\t\t<meta charset=\"utf-8\" />\n\n\t\t<meta name=\"viewport\" content=\"width=device-width, initial-scale=1.0, user-scalable=no\" />\n\n\t\t<meta name=\"description\" content=\"We\u2019re on a journey to advance and democratize artificial intelligence through open source and open science.\" />\n\n\t\t<meta property=\"fb:app_id\" content=\"1321688464574422\" />\n\n\t\t<meta name=\"twitter:card\" content=\"summary_large_image\" />\n\n\t\t<meta name=\"twitter:site\" content=\"@huggingface\" />\n\n\t\t<meta name=\"twitter:image\" content=\"https://cdn-thumbnails.huggingface.co/social-thumbnails/models/CyberNative/CyberBase-13b.png\" />\n\n\t\t<meta property=\"og:title\" content=\"CyberNative/CyberBase-13b \u00b7 Hugging Face\" />\n\n\t\t<meta property=\"og:description\" content=\"We\u2019re on a journey to advance and democratize artificial intelligence through open source and open science.\" />\n\n\t\t<meta property=\"og:type\" content=\"website\" />\n\n\t\t<meta property=\"og:url\" content=\"https://huggingface.co/CyberNative/CyberBase-13b\" />\n\n\t\t<meta property=\"og:image\" content=\"https://cdn-thumbnails.huggingface.co/social-thumbnails/models/CyberNative/CyberBase-13b.png\" />\n\n\t\t<link rel=\"stylesheet\" href=\"/front/build/kube-1114502/style.css\" />\n\n\t\t<link rel=\"preconnect\" href=\"https://fonts.gstatic.com\" />\n\n\t\t<link\n\t\t\thref=\"https://fonts.googleapis.com/css2?family=Source+Sans+Pro:ital,wght@0,200;0,300;0,400;0,600;0,700;1,200;1,300;1,400;1,600;1,700&display=swap\"\n\t\t\trel=\"stylesheet\"\n\t\t/>\n\n\t\t<link\n\t\t\thref=\"https://fonts.googleapis.com/css2?family=IBM+Plex+Mono:wght@400;600;700&display=swap\"\n\t\t\trel=\"stylesheet\"\n\t\t/>\n\n\t\t<link\n\t\t\trel=\"preload\"\n\t\t\thref=\"https://cdnjs.cloudflare.com/ajax/libs/KaTeX/0.12.0/katex.min.css\"\n\t\t\tas=\"style\"\n\t\t\tonload=\"\n\t\t\t\tthis.onload = null;\n\t\t\t\tthis.rel = 'stylesheet';\n\t\t\t\"\n\t\t/>\n\n\t\t<noscript>\n\t\t\t<link rel=\"stylesheet\" href=\"https://cdnjs.cloudflare.com/ajax/libs/KaTeX/0.12.0/katex.min.css\" />\n\t\t</noscript>\n\t\t<script>const guestTheme = document.cookie.match(/theme=(\\w+)/)?.[1]; document.documentElement.classList.toggle('dark', guestTheme === 'dark' || ( (!guestTheme || guestTheme === 'system') && window.matchMedia('(prefers-color-scheme: dark)').matches));</script>\n<link rel=\"canonical\" href=\"https://huggingface.co/CyberNative/CyberBase-13b\">  \n\t\t<title>CyberNative/CyberBase-13b \u00b7 Hugging Face</title>\n\n\t\t<script defer src=\"/js/script.js\"></script>\n\n\t\t<script>\n\t\t\t((window.plausible =\n\t\t\t\twindow.plausible\n\t\t\t\t|| function () {\n\t\t\t\t\t(plausible.q = plausible.q || []).push(arguments);\n\t\t\t\t}),\n\t\t\t\t(plausible.init =\n\t\t\t\t\tplausible.init\n\t\t\t\t\t|| function (i) {\n\t\t\t\t\t\tplausible.o = i || {};\n\t\t\t\t\t}));\n\t\t\tplausible.init({\n\t\t\t\tcustomProperties: {\n\t\t\t\t\tloggedIn: \"false\",\n\t\t\t\t},\n\t\t\t\tendpoint: \"/api/event\",\n\t\t\t});\n\t\t</script>\n\n\t\t<script>\n\t\t\twindow.hubConfig = {\"features\":{\"signupDisabled\":false},\"sshGitUrl\":\"git@hf.co\",\"moonHttpUrl\":\"https:\\/\\/huggingface.co\",\"captchaApiKey\":\"bd5f2066-93dc-4bdd-a64b-a24646ca3859\",\"datasetViewerPublicUrl\":\"https:\\/\\/datasets-server.huggingface.co\",\"stripePublicKey\":\"pk_live_x2tdjFXBCvXo2FFmMybezpeM00J6gPCAAc\",\"environment\":\"production\",\"userAgent\":\"HuggingFace (production)\",\"spacesIframeDomain\":\"hf.space\",\"spacesApiUrl\":\"https:\\/\\/api.hf.space\",\"logoDev\":{\"apiUrl\":\"https:\\/\\/img.logo.dev\\/\",\"apiKey\":\"pk_UHS2HZOeRnaSOdDp7jbd5w\"}};\n\t\t\twindow.requestId = \"Root=1-69b3acd3-1b4bb1020891dc3176ee0f4c\";\n\t\t\twindow.featureFlags = {};\n\t\t</script>\n\t\t<script type=\"text/javascript\" src=\"https://de5282c3ca0c.edge.sdk.awswaf.com/de5282c3ca0c/526cf06acb0d/challenge.js\" defer></script> \n\t</head>\n\t<body class=\"flex flex-col min-h-dvh bg-white dark:bg-gray-950 text-black ModelPage\">\n\t\t<div class=\"flex min-h-dvh flex-col\"><div class=\"SVELTE_HYDRATER contents\" data-target=\"DeviceProvider\" data-props=\"{}\"></div> <div class=\"SVELTE_HYDRATER contents\" data-target=\"SystemThemeMonitor\" data-props=\"{&quot;isLoggedIn&quot;:false}\"></div> <div class=\"SVELTE_HYDRATER contents\" data-target=\"MainHeader\" data-props=\"{&quot;classNames&quot;:&quot;&quot;,&quot;isWide&quot;:false,&quot;isZh&quot;:false,&quot;isPro&quot;:false}\"><header class=\"border-b border-gray-100 \"><div class=\"w-full px-4 container flex h-16 items-center\"><div class=\"flex flex-1 items-center\"><a class=\"mr-5 flex flex-none items-center lg:mr-6\" href=\"/\" data-svelte-h=\"svelte-1otezr5\"><img alt=\"Hugging Face's logo\" class=\"w-7 md:mr-2\" src=\"/front/assets/huggingface_logo-noborder.svg\"> <span class=\"hidden whitespace-nowrap text-lg font-bold md:block\">Hugging Face</span></a> <div class=\"relative flex-1 lg:max-w-sm mr-2 sm:mr-4 md:mr-3 xl:mr-6\"><input autocomplete=\"off\" class=\"w-full dark:bg-gray-950 pl-8 form-input-alt h-9 pr-3 focus:shadow-xl \" name=\"\" placeholder=\"Search models, datasets, users...\"   spellcheck=\"false\" type=\"text\" value=\"\"> <svg class=\"absolute left-2.5 text-gray-400 top-1/2 transform -translate-y-1/2\" xmlns=\"http://www.w3.org/2000/svg\" xmlns:xlink=\"http://www.w3.org/1999/xlink\" aria-hidden=\"true\" focusable=\"false\" role=\"img\" width=\"1em\" height=\"1em\" preserveAspectRatio=\"xMidYMid meet\" viewBox=\"0 0 32 32\"><path d=\"M30 28.59L22.45 21A11 11 0 1 0 21 22.45L28.59 30zM5 14a9 9 0 1 1 9 9a9 9 0 0 1-9-9z\" fill=\"currentColor\"></path></svg> </div> <div class=\"flex flex-none items-center justify-center p-0.5 place-self-stretch lg:hidden\"><button class=\"relative z-40 flex h-6 w-8 items-center justify-center\" type=\"button\"><svg width=\"1em\" height=\"1em\" viewBox=\"0 0 10 10\" class=\"text-xl\" xmlns=\"http://www.w3.org/2000/svg\" xmlns:xlink=\"http://www.w3.org/1999/xlink\" aria-hidden=\"true\" focusable=\"false\" role=\"img\" preserveAspectRatio=\"xMidYMid meet\" fill=\"currentColor\"><path fill-rule=\"evenodd\" clip-rule=\"evenodd\" d=\"M1.65039 2.9999C1.65039 2.8066 1.80709 2.6499 2.00039 2.6499H8.00039C8.19369 2.6499 8.35039 2.8066 8.35039 2.9999C8.35039 3.1932 8.19369 3.3499 8.00039 3.3499H2.00039C1.80709 3.3499 1.65039 3.1932 1.65039 2.9999ZM1.65039 4.9999C1.65039 4.8066 1.80709 4.6499 2.00039 4.6499H8.00039C8.19369 4.6499 8.35039 4.8066 8.35039 4.9999C8.35039 5.1932 8.19369 5.3499 8.00039 5.3499H2.00039C1.80709 5.3499 1.65039 5.1932 1.65039 4.9999ZM2.00039 6.6499C1.80709 6.6499 1.65039 6.8066 1.65039 6.9999C1.65039 7.1932 1.80709 7.3499 2.00039 7.3499H8.00039C8.19369 7.3499 8.35039 7.1932 8.35039 6.9999C8.35039 6.8066 8.19369 6.6499 8.00039 6.6499H2.00039Z\"></path></svg> </button> </div></div> <nav aria-label=\"Main\" class=\"ml-auto hidden lg:block\"><ul class=\"flex items-center gap-x-1 2xl:gap-x-2\"><li class=\"hover:text-indigo-700\"><a class=\"group flex items-center px-2 py-0.5 dark:text-gray-300 dark:hover:text-gray-100\" href=\"/models\"><svg class=\"mr-1.5 text-gray-400 group-hover:text-indigo-500\" style=\"\" xmlns=\"http://www.w3.org/2000/svg\" xmlns:xlink=\"http://www.w3.org/1999/xlink\" aria-hidden=\"true\" focusable=\"false\" role=\"img\" width=\"1em\" height=\"1em\" preserveAspectRatio=\"xMidYMid meet\" viewBox=\"0 0 24 24\"><path class=\"uim-quaternary\" d=\"M20.23 7.24L12 12L3.77 7.24a1.98 1.98 0 0 1 .7-.71L11 2.76c.62-.35 1.38-.35 2 0l6.53 3.77c.29.173.531.418.7.71z\" opacity=\".25\" fill=\"currentColor\"></path><path class=\"uim-tertiary\" d=\"M12 12v9.5a2.09 2.09 0 0 1-.91-.21L4.5 17.48a2.003 2.003 0 0 1-1-1.73v-7.5a2.06 2.06 0 0 1 .27-1.01L12 12z\" opacity=\".5\" fill=\"currentColor\"></path><path class=\"uim-primary\" d=\"M20.5 8.25v7.5a2.003 2.003 0 0 1-1 1.73l-6.62 3.82c-.275.13-.576.198-.88.2V12l8.23-4.76c.175.308.268.656.27 1.01z\" fill=\"currentColor\"></path></svg> Models </a> </li><li class=\"hover:text-red-700\"><a class=\"group flex items-center px-2 py-0.5 dark:text-gray-300 dark:hover:text-gray-100\" href=\"/datasets\"><svg class=\"mr-1.5 text-gray-400 group-hover:text-red-500\" style=\"\" xmlns=\"http://www.w3.org/2000/svg\" xmlns:xlink=\"http://www.w3.org/1999/xlink\" aria-hidden=\"true\" focusable=\"false\" role=\"img\" width=\"1em\" height=\"1em\" preserveAspectRatio=\"xMidYMid meet\" viewBox=\"0 0 25 25\"><ellipse cx=\"12.5\" cy=\"5\" fill=\"currentColor\" fill-opacity=\"0.25\" rx=\"7.5\" ry=\"2\"></ellipse><path d=\"M12.5 15C16.6421 15 20 14.1046 20 13V20C20 21.1046 16.6421 22 12.5 22C8.35786 22 5 21.1046 5 20V13C5 14.1046 8.35786 15 12.5 15Z\" fill=\"currentColor\" opacity=\"0.5\"></path><path d=\"M12.5 7C16.6421 7 20 6.10457 20 5V11.5C20 12.6046 16.6421 13.5 12.5 13.5C8.35786 13.5 5 12.6046 5 11.5V5C5 6.10457 8.35786 7 12.5 7Z\" fill=\"currentColor\" opacity=\"0.5\"></path><path d=\"M5.23628 12C5.08204 12.1598 5 12.8273 5 13C5 14.1046 8.35786 15 12.5 15C16.6421 15 20 14.1046 20 13C20 12.8273 19.918 12.1598 19.7637 12C18.9311 12.8626 15.9947 13.5 12.5 13.5C9.0053 13.5 6.06886 12.8626 5.23628 12Z\" fill=\"currentColor\"></path></svg> Datasets </a> </li><li class=\"hover:text-blue-700\"><a class=\"group flex items-center px-2 py-0.5 dark:text-gray-300 dark:hover:text-gray-100\" href=\"/spaces\"><svg class=\"mr-1.5 text-gray-400 group-hover:text-blue-500\" xmlns=\"http://www.w3.org/2000/svg\" xmlns:xlink=\"http://www.w3.org/1999/xlink\" aria-hidden=\"true\" focusable=\"false\" role=\"img\" width=\"1em\" height=\"1em\" viewBox=\"0 0 25 25\"><path opacity=\".5\" d=\"M6.016 14.674v4.31h4.31v-4.31h-4.31ZM14.674 14.674v4.31h4.31v-4.31h-4.31ZM6.016 6.016v4.31h4.31v-4.31h-4.31Z\" fill=\"currentColor\"></path><path opacity=\".75\" fill-rule=\"evenodd\" clip-rule=\"evenodd\" d=\"M3 4.914C3 3.857 3.857 3 4.914 3h6.514c.884 0 1.628.6 1.848 1.414a5.171 5.171 0 0 1 7.31 7.31c.815.22 1.414.964 1.414 1.848v6.514A1.914 1.914 0 0 1 20.086 22H4.914A1.914 1.914 0 0 1 3 20.086V4.914Zm3.016 1.102v4.31h4.31v-4.31h-4.31Zm0 12.968v-4.31h4.31v4.31h-4.31Zm8.658 0v-4.31h4.31v4.31h-4.31Zm0-10.813a2.155 2.155 0 1 1 4.31 0 2.155 2.155 0 0 1-4.31 0Z\" fill=\"currentColor\"></path><path opacity=\".25\" d=\"M16.829 6.016a2.155 2.155 0 1 0 0 4.31 2.155 2.155 0 0 0 0-4.31Z\" fill=\"currentColor\"></path></svg> Spaces </a> </li><li class=\"hover:text-blue-800 dark:text-blue-400 dark:hover:text-blue-300 max-xl:hidden\"><a class=\"group flex items-center px-2 py-0.5 dark:text-gray-300 dark:hover:text-gray-100\" href=\"/storage\"><svg class=\"mr-1.5 text-gray-400 text-blue-600! dark:text-blue-500!\" xmlns=\"http://www.w3.org/2000/svg\" aria-hidden=\"true\" focusable=\"false\" role=\"img\" width=\"1em\" height=\"1em\" preserveAspectRatio=\"xMidYMid meet\" viewBox=\"0 0 48 48\" fill=\"none\"><path opacity=\"0.25\" d=\"M36 4H12C7.58172 4 4 7.58172 4 12V36C4 40.4183 7.58172 44 12 44H36C40.4183 44 44 40.4183 44 36V12C44 7.58172 40.4183 4 36 4Z\" fill=\"currentColor\"></path><path opacity=\"0.5\" d=\"M31 11H17C13.6863 11 11 13.6863 11 17V31C11 34.3137 13.6863 37 17 37H31C34.3137 37 37 34.3137 37 31V17C37 13.6863 34.3137 11 31 11Z\" fill=\"currentColor\"></path><path d=\"M27 18H21C19.3431 18 18 19.3431 18 21V27C18 28.6569 19.3431 30 21 30H27C28.6569 30 30 28.6569 30 27V21C30 19.3431 28.6569 18 27 18Z\" fill=\"currentColor\"></path></svg> Buckets <span class=\"ml-1.5 translate-y-px rounded bg-blue-600/15 px-1 py-px text-[.65rem] font-bold uppercase leading-tight text-blue-600 dark:bg-blue-500/20 dark:text-blue-300\" data-svelte-h=\"svelte-qvhwyw\">new</span></a> </li><li class=\"hover:text-yellow-700\"><a class=\"group flex items-center px-2 py-0.5 dark:text-gray-300 dark:hover:text-gray-100\" href=\"/docs\"><svg xmlns=\"http://www.w3.org/2000/svg\" xmlns:xlink=\"http://www.w3.org/1999/xlink\" aria-hidden=\"true\" role=\"img\" class=\"mr-1.5 text-gray-400 group-hover:text-yellow-500\" width=\"1em\" height=\"1em\" preserveAspectRatio=\"xMidYMid meet\" viewBox=\"0 0 16 16\"><path d=\"m2.28 3.7-.3.16a.67.67 0 0 0-.34.58v8.73l.01.04.02.07.01.04.03.06.02.04.02.03.04.06.05.05.04.04.06.04.06.04.08.04.08.02h.05l.07.02h.11l.04-.01.07-.02.03-.01.07-.03.22-.12a5.33 5.33 0 0 1 5.15.1.67.67 0 0 0 .66 0 5.33 5.33 0 0 1 5.33 0 .67.67 0 0 0 1-.58V4.36a.67.67 0 0 0-.34-.5l-.3-.17v7.78a.63.63 0 0 1-.87.59 4.9 4.9 0 0 0-4.35.35l-.65.39a.29.29 0 0 1-.15.04.29.29 0 0 1-.16-.04l-.65-.4a4.9 4.9 0 0 0-4.34-.34.63.63 0 0 1-.87-.59V3.7Z\" fill=\"currentColor\" class=\"dark:opacity-40\"></path><path fill-rule=\"evenodd\" clip-rule=\"evenodd\" d=\"M8 3.1a5.99 5.99 0 0 0-5.3-.43.66.66 0 0 0-.42.62v8.18c0 .45.46.76.87.59a4.9 4.9 0 0 1 4.34.35l.65.39c.05.03.1.04.16.04.05 0 .1-.01.15-.04l.65-.4a4.9 4.9 0 0 1 4.35-.34.63.63 0 0 0 .86-.59V3.3a.67.67 0 0 0-.41-.62 5.99 5.99 0 0 0-5.3.43l-.3.17L8 3.1Zm.73 1.87a.43.43 0 1 0-.86 0v5.48a.43.43 0 0 0 .86 0V4.97Z\" fill=\"currentColor\" class=\"opacity-40 dark:opacity-100\"></path><path d=\"M8.73 4.97a.43.43 0 1 0-.86 0v5.48a.43.43 0 1 0 .86 0V4.96Z\" fill=\"currentColor\" class=\"dark:opacity-40\"></path></svg> Docs </a> </li><li class=\"hover:text-black dark:hover:text-white max-2xl:hidden\"><a class=\"group flex items-center px-2 py-0.5 dark:text-gray-300 dark:hover:text-gray-100\" href=\"/enterprise\"><svg class=\"mr-1.5 text-gray-400 group-hover:text-black dark:group-hover:text-white\" xmlns=\"http://www.w3.org/2000/svg\" fill=\"none\" aria-hidden=\"true\" focusable=\"false\" role=\"img\" width=\"1em\" height=\"1em\" preserveAspectRatio=\"xMidYMid meet\" viewBox=\"0 0 12 12\"><path fill-rule=\"evenodd\" clip-rule=\"evenodd\" d=\"M4.9 1.35a3.16 3.16 0 0 0-2.8 2.07L.37 8.58C0 9.71.7 10.65 1.86 10.65H7.3a3.2 3.2 0 0 0 2.84-2.07l1.67-5.16c.36-1.13-.3-2.07-1.46-2.07H4.91Zm.4 2.07L3.57 8.47h3.57l.36-1.12H5.4l.28-.91h1.75l.4-1.1H6.07l.3-.83h2l.36-1.1H5.27h.04Z\" fill=\"currentColor\"></path></svg> Enterprise </a> </li> <li data-svelte-h=\"svelte-1gnwgit\"><a class=\"group flex items-center px-2 py-0.5 dark:text-gray-300 dark:hover:text-gray-100\" href=\"/pricing\">Pricing</a></li> <li><div class=\"relative group\"> <button class=\"px-2 py-0.5 hover:text-gray-500 dark:hover:text-gray-600 flex items-center \" type=\"button\"> <svg class=\" text-gray-500 w-5 group-hover:text-gray-400 dark:text-gray-300 dark:group-hover:text-gray-100\" xmlns=\"http://www.w3.org/2000/svg\" xmlns:xlink=\"http://www.w3.org/1999/xlink\" aria-hidden=\"true\" focusable=\"false\" role=\"img\" width=\"1em\" height=\"1em\" viewBox=\"0 0 32 18\" preserveAspectRatio=\"xMidYMid meet\"><path fill-rule=\"evenodd\" clip-rule=\"evenodd\" d=\"M14.4504 3.30221C14.4504 2.836 14.8284 2.45807 15.2946 2.45807H28.4933C28.9595 2.45807 29.3374 2.836 29.3374 3.30221C29.3374 3.76842 28.9595 4.14635 28.4933 4.14635H15.2946C14.8284 4.14635 14.4504 3.76842 14.4504 3.30221Z\" fill=\"currentColor\"></path><path fill-rule=\"evenodd\" clip-rule=\"evenodd\" d=\"M14.4504 9.00002C14.4504 8.53382 14.8284 8.15588 15.2946 8.15588H28.4933C28.9595 8.15588 29.3374 8.53382 29.3374 9.00002C29.3374 9.46623 28.9595 9.84417 28.4933 9.84417H15.2946C14.8284 9.84417 14.4504 9.46623 14.4504 9.00002Z\" fill=\"currentColor\"></path><path fill-rule=\"evenodd\" clip-rule=\"evenodd\" d=\"M14.4504 14.6978C14.4504 14.2316 14.8284 13.8537 15.2946 13.8537H28.4933C28.9595 13.8537 29.3374 14.2316 29.3374 14.6978C29.3374 15.164 28.9595 15.542 28.4933 15.542H15.2946C14.8284 15.542 14.4504 15.164 14.4504 14.6978Z\" fill=\"currentColor\"></path><path fill-rule=\"evenodd\" clip-rule=\"evenodd\" d=\"M1.94549 6.87377C2.27514 6.54411 2.80962 6.54411 3.13928 6.87377L6.23458 9.96907L9.32988 6.87377C9.65954 6.54411 10.194 6.54411 10.5237 6.87377C10.8533 7.20343 10.8533 7.73791 10.5237 8.06756L6.23458 12.3567L1.94549 8.06756C1.61583 7.73791 1.61583 7.20343 1.94549 6.87377Z\" fill=\"currentColor\"></path></svg>  </button>   </div></li> <li data-svelte-h=\"svelte-vattrg\"><hr class=\"h-5 w-0.5 border-none bg-gray-100 dark:bg-gray-800\"></li> <li data-svelte-h=\"svelte-8rorfs\"><a class=\"block cursor-pointer whitespace-nowrap px-2 py-0.5 hover:text-gray-500 dark:text-gray-300 dark:hover:text-gray-100\" href=\"/login\">Log In</a></li> <li data-svelte-h=\"svelte-3jq805\"><a class=\"whitespace-nowrap rounded-full border border-transparent bg-gray-900 px-3 py-1 leading-none text-white hover:border-black hover:bg-white hover:text-black\" href=\"/join\">Sign Up</a></li></ul></nav></div></header></div>    <div class=\"SVELTE_HYDRATER contents\" data-target=\"SSOBanner\" data-props=\"{}\"></div>  <main class=\"flex flex-1 flex-col\"> <div class=\"SVELTE_HYDRATER contents\" data-target=\"ModelHeader\" data-props=\"{&quot;activeTab&quot;:&quot;modelCard&quot;,&quot;author&quot;:{&quot;_id&quot;:&quot;64a43122e3cf200cbf8a03b3&quot;,&quot;avatarUrl&quot;:&quot;https://cdn-avatars.huggingface.co/v1/production/uploads/64a43122e3cf200cbf8a03b3/xilplM2M8Sjn3jLGyvwma.jpeg&quot;,&quot;fullname&quot;:&quot;Byte&quot;,&quot;name&quot;:&quot;CyberNative&quot;,&quot;type&quot;:&quot;user&quot;,&quot;isPro&quot;:false,&quot;isHf&quot;:false,&quot;isHfAdmin&quot;:false,&quot;isMod&quot;:false,&quot;followerCount&quot;:35,&quot;isUserFollowing&quot;:false},&quot;canReadRepoSettings&quot;:false,&quot;canWriteRepoContent&quot;:false,&quot;canDisable&quot;:false,&quot;model&quot;:{&quot;author&quot;:&quot;CyberNative&quot;,&quot;cardData&quot;:{&quot;license&quot;:&quot;llama2&quot;,&quot;base_model&quot;:[&quot;lmsys/vicuna-13b-v1.5-16k&quot;]},&quot;cardExists&quot;:true,&quot;config&quot;:{&quot;architectures&quot;:[&quot;LlamaForCausalLM&quot;],&quot;model_type&quot;:&quot;llama&quot;,&quot;quantization_config&quot;:{&quot;load_in_4bit&quot;:false,&quot;load_in_8bit&quot;:true,&quot;quant_method&quot;:&quot;bitsandbytes&quot;},&quot;tokenizer_config&quot;:{&quot;bos_token&quot;:{&quot;__type&quot;:&quot;AddedToken&quot;,&quot;content&quot;:&quot;&lt;s>&quot;,&quot;lstrip&quot;:false,&quot;normalized&quot;:false,&quot;rstrip&quot;:false,&quot;single_word&quot;:false},&quot;eos_token&quot;:{&quot;__type&quot;:&quot;AddedToken&quot;,&quot;content&quot;:&quot;&lt;/s>&quot;,&quot;lstrip&quot;:false,&quot;normalized&quot;:false,&quot;rstrip&quot;:false,&quot;single_word&quot;:false},&quot;pad_token&quot;:null,&quot;unk_token&quot;:{&quot;__type&quot;:&quot;AddedToken&quot;,&quot;content&quot;:&quot;&lt;unk>&quot;,&quot;lstrip&quot;:false,&quot;normalized&quot;:false,&quot;rstrip&quot;:false,&quot;single_word&quot;:false},&quot;use_default_system_prompt&quot;:true}},&quot;createdAt&quot;:&quot;2023-08-18T00:24:52.000Z&quot;,&quot;discussionsDisabled&quot;:false,&quot;discussionsSorting&quot;:&quot;recently-created&quot;,&quot;downloads&quot;:4,&quot;downloadsAllTime&quot;:5467,&quot;id&quot;:&quot;CyberNative/CyberBase-13b&quot;,&quot;isLikedByUser&quot;:false,&quot;availableInferenceProviders&quot;:[],&quot;showHuggingChatEntry&quot;:false,&quot;inference&quot;:&quot;&quot;,&quot;lastModified&quot;:&quot;2026-01-07T21:14:15.000Z&quot;,&quot;likes&quot;:30,&quot;pipeline_tag&quot;:&quot;text-generation&quot;,&quot;library_name&quot;:&quot;transformers&quot;,&quot;librariesOther&quot;:[],&quot;trackDownloads&quot;:true,&quot;model-index&quot;:null,&quot;private&quot;:false,&quot;repoType&quot;:&quot;model&quot;,&quot;gated&quot;:false,&quot;tags&quot;:[&quot;transformers&quot;,&quot;pytorch&quot;,&quot;llama&quot;,&quot;text-generation&quot;,&quot;arxiv:2307.09288&quot;,&quot;arxiv:2306.05685&quot;,&quot;base_model:lmsys/vicuna-13b-v1.5-16k&quot;,&quot;base_model:quantized:lmsys/vicuna-13b-v1.5-16k&quot;,&quot;license:llama2&quot;,&quot;text-generation-inference&quot;,&quot;endpoints_compatible&quot;,&quot;8-bit&quot;,&quot;bitsandbytes&quot;,&quot;deploy:azure&quot;,&quot;region:us&quot;],&quot;tag_objs&quot;:[{&quot;id&quot;:&quot;text-generation&quot;,&quot;label&quot;:&quot;Text Generation&quot;,&quot;type&quot;:&quot;pipeline_tag&quot;,&quot;subType&quot;:&quot;nlp&quot;},{&quot;id&quot;:&quot;transformers&quot;,&quot;label&quot;:&quot;Transformers&quot;,&quot;type&quot;:&quot;library&quot;},{&quot;id&quot;:&quot;pytorch&quot;,&quot;label&quot;:&quot;PyTorch&quot;,&quot;type&quot;:&quot;library&quot;},{&quot;id&quot;:&quot;llama&quot;,&quot;label&quot;:&quot;llama&quot;,&quot;type&quot;:&quot;other&quot;,&quot;clickable&quot;:true},{&quot;id&quot;:&quot;base_model:lmsys/vicuna-13b-v1.5-16k&quot;,&quot;label&quot;:&quot;base_model:lmsys/vicuna-13b-v1.5-16k&quot;,&quot;type&quot;:&quot;other&quot;,&quot;clickable&quot;:true},{&quot;id&quot;:&quot;base_model:quantized:lmsys/vicuna-13b-v1.5-16k&quot;,&quot;label&quot;:&quot;base_model:quantized:lmsys/vicuna-13b-v1.5-16k&quot;,&quot;type&quot;:&quot;other&quot;,&quot;clickable&quot;:true},{&quot;id&quot;:&quot;text-generation-inference&quot;,&quot;label&quot;:&quot;text-generation-inference&quot;,&quot;type&quot;:&quot;other&quot;,&quot;clickable&quot;:true},{&quot;i",
  "text_excerpt": "const guestTheme = document.cookie.match(/theme=(\\w+)/)?.[1]; document.documentElement.classList.toggle('dark', guestTheme === 'dark' || ( (!guestTheme || guestTheme === 'system') && window.matchMedia('(prefers-color-scheme: dark)').matches)); CyberNative/CyberBase-13b \u00b7 Hugging Face ((window.plausible = window.plausible || function () { (plausible.q = plausible.q || []).push(arguments); }), (plausible.init = plausible.init || function (i) { plausible.o = i || {}; })); plausible.init({ customProperties: { loggedIn: \"false\", }, endpoint: \"/api/event\", }); window.hubConfig = {\"features\":{\"signupDisabled\":false},\"sshGitUrl\":\"git@hf.co\",\"moonHttpUrl\":\"https:\\/\\/huggingface.co\",\"captchaApiKey\":\"bd5f2066-93dc-4bdd-a64b-a24646ca3859\",\"datasetViewerPublicUrl\":\"https:\\/\\/datasets-server.huggingface.co\",\"stripePublicKey\":\"pk_live_x2tdjFXBCvXo2FFmMybezpeM00J6gPCAAc\",\"environment\":\"production\",\"userAgent\":\"HuggingFace (production)\",\"spacesIframeDomain\":\"hf.space\",\"spacesApiUrl\":\"https:\\/\\/api.hf.space\",\"logoDev\":{\"apiUrl\":\"https:\\/\\/img.logo.dev\\/\",\"apiKey\":\"pk_UHS2HZOeRnaSOdDp7jbd5w\"}}; window.requestId = \"Root=1-69b3acd3-1b4bb1020891dc3176ee0f4c\"; window.featureFlags = {}; Hugging Face Models Datasets Spaces Buckets new Docs Enterprise Pricing Log In Sign Up &quot;,&quot;lstrip&quot;:false,&quot;normalized&quot;:false,&quot;rstrip&quot;:false,&quot;single_word&quot;:false},&quot;eos_token&quot;:{&quot;__type&quot;:&quot;AddedToken&quot;,&quot;content&quot;:&quot;&lt;/s>&quot;,&quot;lstrip&quot;:false,&quot;normalized&quot;:false,&quot;rstrip&quot;:false,&quot;single_word&quot;:false},&quot;pad_token&quot;:null,&quot;unk_token&quot;:{&quot;__type&quot;:&quot;AddedToken&quot;,&quot;content&quot;:&quot;&lt;unk>&quot;,&quot;lstrip&quot;:false,&quot;normalized&quot;:false,&quot;rstrip&quot;:false,&quot;single_word&quot;:false},&quot;use_default_system_prompt&quot;:true}},&quot;createdAt&quot;:&quot;2023-08-18T00:24:52.000Z&quot;,&quot;discussionsDisabled&quot;:false,&quot;discussionsSorting&quot;:&quot;recently-created&quot;,&quot;downloads&quot;:4,&quot;downloadsAllTime&quot;:5467,&quot;id&quot;:&quot;CyberNative/CyberBase-13b&quot;,&quot;isLikedByUser&quot;:false,&quot;availableInferenceProviders&quot;:[],&quot;showHuggingChatEntry&quot;:false,&quot;inference&quot;:&quot;&quot;,&quot;lastModified&quot;:&quot;2026-01-07T21:14:15.000Z&quot;,&quot;likes&quot;:30,&quot;pipeline_tag&quot;:&quot;text-generation&quot;,&quot;library_name&quot;:&quot;transformers&quot;,&quot;librariesOther&quot;:[],&quot;trackDownloads&quot;:true,&quot;model-index&quot;:null,&quot;private&quot;:false,&quot;repoType&quot;:&quot;model&quot;,&quot;gated&quot;:false,&quot;tags&quot;:[&quot;transformers&quot;,&quot;pytorch&quot;,&quot;llama&quot;,&quot;text-generation&quot;,&quot;arxiv:2307.09288&quot;,&quot;arxiv:2306.05685&quot;,&quot;base_model:lmsys/vicuna-13b-v1.5-16k&quot;,&quot;base_model:quantized:lmsys/vicuna-13b-v1.5-16k&quot;,&quot;license:llama2&quot;,&quot;text-generation-inference&quot;,&quot;endpoints_compatible&quot;,&quot;8-bit&quot;,&quot;bitsandbytes&quot;,&quot;deploy:azure&quot;,&quot;region:us&quot;],&quot;tag_objs&quot;:[{&quot;id&quot;:&quot;text-generation&quot;,&quot;label&quot;:&quot;Text Generation&quot;,&quot;type&quot;:&quot;pipeline_tag&quot;,&quot;subType&quot;:&quot;nlp&quot;},{&quot;id&quot;:&quot;transformers&quot;,&quot;label&quot;:&quot;Transformers&quot;,&quot;type&quot;:&quot;library&quot;},{&quot;id&quot;:&quot;pytorch&quot;,&quot;label&quot;:&quot;PyTorch&quot;,&quot;type&quot;:&quot;library&quot;},{&quot;id&quot;:&quot;llama&quot;,&quot;label&quot;:&quot;llama&quot;,&quot;type&quot;:&quot;other&quot;,&quot;clickable&quot;:true},{&quot;id&quot;:&quot;base_model:lmsys/vicuna-13b-v1.5-16k&quot;,&quot;label&quot;:&quot;base_model:lmsys/vicuna-13b-v1.5-16k&quot;,&quot;type&quot;:&quot;other&quot;,&quot;clickable&quot;:true},{&quot;id&quot;:&quot;base_model:quantized:lmsys/vicuna-13b-v1.5-16k&quot;,&quot;label&quot;:&quot;base_model:quantized:lmsys/vicuna-13b-v1.5-16k&quot;,&quot;type&quot;:&quot;other&quot;,&quot;clickable&quot;:true},{&quot;id&quot;:&quot;text-generation-inference&quot;,&quot;label&quot;:&quot;text-generation-inference&quot;,&quot;type&quot;:&quot;other&quot;,&quot;clickable&quot;:true},{&quot;i",
  "truncated": true,
  "insecure_tls_retry_used": false,
  "timestamp": "2026-03-13T06:21:07.884661+00:00"
}
result

Input:
{}
Result:
1. **L40S GPU for AI and Graphics Performance | NVIDIA** [source_quality=MEDIUM]
   Measured performance; NVIDIA L40S Llama 2-7B/13B/70B,ISL=2048, OSL=128, BS=1;: FP8. ... Talk with an NVIDIA Partner. ... Talk to an NVIDIA product specialist about your professional needs.
   https://www.nvidia.com/en-us/data-center/l40s/

2. **Everything you need to know about the NVIDIA L40S GPU | Ori** [source_quality=LOW]
   Here’s a quick rundown of A100 vs L40S specifications · In terms of sheer performance, L40S has an edge with up to 4.7x (FP32 TFLOPS) higher performance. However, for many workloads GPU memory (VRAM) is as important as the processing power, ...
   https://www.ori.co/blog/nvidia-l40s-gpu-comprehensive-overview

3. **NVIDIA L40S Datasheet** [source_quality=LOW]
   The NVIDIA L40S Datasheet provides an overview of product specifications and more.
   https://resources.nvidia.com/en-us-l40s/l40s-datasheet-28413

4. **NVIDIA L40S | AI and High Performance Computing - Leadtek** [source_quality=LOW]
   NVIDIA Omniverse™ makes it possible to connect, develop, and operate the next wave of industrial digitalization applications. With powerful RTX graphics and AI capabilities, L40S delivers exceptional performance for Universal Scene Description (OpenUSD)-based 3D and simulation workflows built on Omniverse. ... Revised web page of product spec ...
   https://www.leadtek.com/eng/products/AI_HPC(37)/NVIDIA_L40S(40995)/detail

5. **ThinkSystem NVIDIA L40S 48GB PCIe Gen4 Passive GPU Product Guide > Lenovo Press** [source_quality=LOW]
   This product guide provides essential presales information to understand the NVIDIA L40S GPU and its key features, specifications, and compatibility.
   https://lenovopress.lenovo.com/lp1812-nvidia-l40s-48gb-pcie-gen4-passive-gpu
result

Input:
{}
Result:
1. **NVIDIA AI Enterprise and NVIDIA vGPU (C-Series)** [source_quality=LOW]
   | Board | vGPU |
 --- |
| NVIDIA L40 |  Generic Linux with KVM hypervisors (#f7), Red Hat Enterprise Linux KVM, and Ubuntu:  + All NVIDIA vGPU (C-Series)  Since VMware vSphere 8.0:  + All NVIDIA vGPU (C-Series)  VMware vSphere 7.x releases:  + L40-48C |
| NVIDIA L40S |  Generic Linux with KVM hypervisors (#f7), Red Hat Enterprise Linux KVM, and Ubuntu:  + All NVIDIA vGPU (C-Series)  Since VMware vSphere 8.0:  + All NVIDIA vGPU (C-Series)  VMware vSphere 7.x releases:  + L40S-48C |
| NVIDIA L20 |  Generic Linux with KVM hypervisors (#f7), Red Hat Enterprise Linux KVM, and Ubuntu:  + All NVIDIA vGPU (C-Series)  Since VMware vSphere 8.0:  + All NVIDIA vGPU (C-Series)  VMware vSphere 7.x releases:  + L20-48C | [...] 1

Table 39 NVIDIA vGPU (C-Series) for NVIDIA L40S#

| Virtual GPU Type | Frame Buffer (MB) | Maximum vGPUs per GPU in Equal-Size Mode | Maximum vGPUs per GPU in Mixed-Size Mode | Maximum Display Resolution (#f4) | Virtual Displays per vGPU |
 ---  ---  --- |
| L40S-48C | 49152 | 1 | 1 | 3840x2400 | 1 |
| L40S-24C | 24576 | 2 | 2 | 3840x2400 | 1 |
| L40S-16C | 16384 | 3 | 2 | 3840x2400 | 1 |
| L40S-12C | 12288 | 4 | 4 | 3840x2400 | 1 |
| L40S-8C | 8192 | 6 | 4 | 3840x2400 | 1 |
| L40S-6C | 6144 | 8 | 8 | 3840x2400 | 1 |
| L40S-4C | 4096 | 12 (#f5) | 8 | 3840x2400 | 1 |

Virtual GPU Type

Frame Buffer (MB)

Maximum vGPUs per GPU in Equal-Size Mode

Maximum vGPUs per GPU in Mixed-Size Mode

Maximum Display Resolution (#f4)

Virtual Displays per vGPU

L40S-48C

49152

1

1

3840x2400

1 [...] Board

vGPU

NVIDIA L40

All NVIDIA vGPU (C-Series)

All NVIDIA vGPU (C-Series)

L40-48C

NVIDIA L40S

All NVIDIA vGPU (C-Series)

All NVIDIA vGPU (C-Series)

L40S-48C

NVIDIA L20

All NVIDIA vGPU (C-Series)

All NVIDIA vGPU (C-Series)

L20-48C

NVIDIA L4

All NVIDIA vGPU (C-Series)

All NVIDIA vGPU (C-Series)

L4-24C

NVIDIA L2

All NVIDIA vGPU (C-Series)

All NVIDIA vGPU (C-Series)

L2-24C

NVIDIA RTX 6000 Ada

All NVIDIA vGPU (C-Series)

All NVIDIA vGPU (C-Series)

RTX 6000 Ada-48C

NVIDIA RTX 5880 Ada

All NVIDIA vGPU (C-Series)

All NVIDIA vGPU (C-Series)

RTX 5880 Ada-48C

NVIDIA RTX 5000 Ada

All NVIDIA vGPU (C-Series)

All NVIDIA vGPU (C-Series)

RTX 5000 Ada-32C

Table 21 Multiple vGPU Support on the NVIDIA Ampere GPU Architecture#
   https://docs.nvidia.com/ai-enterprise/release-6/6.3/appendix/vgpu.html

2. **NVIDIA vGPU (C-Series) Documentation — NVIDIA AI Enterprise** [source_quality=LOW]
   Board

vGPU

NVIDIA L40S

Generic Linux with KVM hypervisors, Red Hat Enterprise Linux KVM, and Ubuntu:

All NVIDIA vGPU (C-Series)

Since VMware vSphere 8.0:

All NVIDIA vGPU (C-Series)

VMware vSphere 7.x releases:

L40S-48C

NVIDIA L40

Generic Linux with KVM hypervisors, Red Hat Enterprise Linux KVM, and Ubuntu:

All NVIDIA vGPU (C-Series)

Since VMware vSphere 8.0:

All NVIDIA vGPU (C-Series)

VMware vSphere 7.x releases:

L40-48C

NVIDIA L20

Generic Linux with KVM hypervisors, Red Hat Enterprise Linux KVM, and Ubuntu:

All NVIDIA vGPU (C-Series)

Since VMware vSphere 8.0:

All NVIDIA vGPU (C-Series)

VMware vSphere 7.x releases:

L20-48C

NVIDIA L4

Generic Linux with KVM hypervisors, Red Hat Enterprise Linux KVM, and Ubuntu:

All NVIDIA vGPU (C-Series)

Since VMware vSphere 8.0: [...] | Board | vGPU |
 --- |
| NVIDIA L40S | Generic Linux with KVM hypervisors, Red Hat Enterprise Linux KVM, and Ubuntu:    All NVIDIA vGPU (C-Series)   Since VMware vSphere 8.0:    All NVIDIA vGPU (C-Series)   VMware vSphere 7.x releases:    L40S-48C |
| NVIDIA L40 | Generic Linux with KVM hypervisors, Red Hat Enterprise Linux KVM, and Ubuntu:    All NVIDIA vGPU (C-Series)   Since VMware vSphere 8.0:    All NVIDIA vGPU (C-Series)   VMware vSphere 7.x releases:    L40-48C |
| NVIDIA L20 | Generic Linux with KVM hypervisors, Red Hat Enterprise Linux KVM, and Ubuntu:    All NVIDIA vGPU (C-Series)   Since VMware vSphere 8.0:    All NVIDIA vGPU (C-Series)   VMware vSphere 7.x releases:    L20-48C | [...] | Board | vGPU |
 --- |
| NVIDIA L40 | L40-48C |
| NVIDIA L40S | L40S-48C |
|  NVIDIA L20  NVIDIA L20 liquid-cooled | L20-48C |
| NVIDIA L4 | L4-24C |
| NVIDIA L2 | L2-24C |
| NVIDIA RTX 6000 Ada | RTX 6000 Ada-48C |
| NVIDIA RTX 5880 Ada | RTX 5880 Ada-48C |
| NVIDIA RTX 5000 Ada | RTX 6000 Ada-32C |

Board

vGPU

NVIDIA L40

L40-48C

NVIDIA L40S

L40S-48C

NVIDIA L20

NVIDIA L20 liquid-cooled

L20-48C

NVIDIA L4

L4-24C

NVIDIA L2

L2-24C

NVIDIA RTX 6000 Ada

RTX 6000 Ada-48C

NVIDIA RTX 5880 Ada

RTX 5880 Ada-48C

NVIDIA RTX 5000 Ada

RTX 6000 Ada-32C

Table 33 Unified Memory Support on the NVIDIA Hopper GPU Architecture#
   https://docs.nvidia.com/ai-enterprise/release-5/latest/appendix/appendix-misc.html

3. **Selecting the Right NVIDIA GPU for Virtualization** [source_quality=LOW]
   The NVIDIA® L40S is the highest-performance Ada GPU for AI inference, AI training, and compute-intensive workloads, while also delivering excellent visual computing performance. Based on the NVIDIA Ada Lovelace GPU architecture, it provides exceptional performance for both advanced visual computing and AI workloads in data center and edge deployments. Featuring 142 third-generation RT Cores and 568 fourth-generation Tensor Cores with FP8 support, it accelerates real-time ray tracing, deep learning training and inference, generative AI workloads, and simulation workflows. With 48GB of graphics memory, the L40S delivers outstanding performance across compute-intensive tasks, batch and real-time rendering, virtual workstations, and cloud gaming. When combined with NVIDIA RTX™ Virtual [...] The NVIDIA® L40, built on the NVIDIA Ada Lovelace GPU architecture, delivers unprecedented visual computing performance and provides revolutionary neural graphics, rendering, and AI capabilities for the most demanding graphics-driven workloads. It features 142 third-generation RT Cores for enhanced real-time ray tracing and 568 fourth-generation Tensor Cores with FP8 support, paired with the latest CUDA Cores and 48GB of graphics memory. The L40 excels at high-performance virtual workstations, large-scale digital twins in NVIDIA Omniverse, and advanced visualization workloads, delivering up to twice the performance of the previous generation at the same power. When combined with NVIDIA RTX™ Virtual Workstation (vWS) software, the L40 supports immersive, high-fidelity virtual workstations [...] | Specification | RTX PRO 6000  Blackwell Server  Edition | L40S | L40 | L4 | A40 | A10 | A16 |
| GPUs/Board | 1 | 1 | 1 | 1 | 1 | 1 | 4 |
| Architecture | Blackwell | Ada Lovelace | Ada Lovelace | Ada Lovelace | Ampere | Ampere | Ampere |
| RTX Technology | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ |
| Memory Size and Type | 96GB  GDDR7 | 48GB  GDDR6 | 48GB  GDDR6 | 24GB  GDDR6 | 48GB  GDDR6 | 24GB  GDDR6 | 64GB (16GB per GPU)  GDDR6 |
| vGPU Profile Sizes (GB) | 2, 3, 4, 6, 8, 12, 16, 24, 32, 48, 96 | 1, 2, 3, 4, 6, 8, 12, 16, 24, 48 | 1, 2, 3, 4, 6, 8, 12, 16, 24, 48 | 1, 2, 3, 4, 6, 8, 12, 24 | 1, 2, 3, 4, 6, 8, 12, 16, 24, 48 | 1, 2, 3, 4, 6, 8, 12, 24 | 1, 2, 3 (since vGPU 19.1), 4, 8, 16 |
| MIG Support | Yes | No | No | No | No | No | No |
| NVLink Support | No | No | No | No | Yes | No | No |
   https://docs.nvidia.com/vgpu/sizing/virtual-workstation/latest/right-gpu.html

4. **Sizing Methodology — NVIDIA RTX Virtual Workstation (vWS)** [source_quality=LOW]
   Heteroegeneous vGPU allows support of different vGPU profiles (A, B, and Q series) as well as different vGPU sizes on the same physical GPU. For example, an L4 GPU with heterogeneous vGPU can host an L4-8Q and L4-2B vGPU instances. However, the maximum number of vGPU instances of a given size that can be supported is the closest power-of-2 to the number of instances with homogeneous vGPU.

In the below example, we see that an L40S GPU with 48 GB of GPU memory can support:

6 instances of the L40S-8Q profile with homogeneous vGPU

4 instances of the L40S-8Q profile with heterogeneous vGPU

Table 8 L40S-8Q vGPU Profile#

| vGPU Profile | GPU Memory  (MB) | Maximum vGPUs per GPU with  Homogeneous vGPU | Maximum vGPUs per GPU with  Heterogeneous vGPU |
 ---  --- |
| L40S-8Q | 8192 | 6 | 4 | [...] vGPU Profile

GPU Memory

(MB)

Maximum vGPUs per GPU with

Homogeneous vGPU

Maximum vGPUs per GPU with

Heterogeneous vGPU

L40S-8Q

8192

6

4

For more information, refer to Valid Time-Sliced Virtual GPU Configurations on a Single GPU.

The following diagram shows the supported placements for each size of vGPU on a GPU based on the Ada Lovelace GPU architecture with a total of 48 GB of frame buffer with heterogeneous vGPU:

_images/vgpu-009.png

Figure 7 vGPU Placements for Ada Lovelace GPUs with 48 GB Frame Buffer#

For more details, refer to vGPU Placements for GPUs.

Note
   https://docs.nvidia.com/vgpu/sizing/virtual-workstation/latest/methodology.html

5. **vGPU Features - NVIDIA Documentation** [source_quality=LOW]
   In heterogeneous vGPU, the maximum number of vGPU instances of a given size may be lower than the total framebuffer size would allow, due to packing and alignment constraints of other vGPU resources. For example, an L40S GPU with 48 GB of GPU memory can support:

6 instances of the L40S-8Q profile in equal-size mode.

4 instances of the L40S-8Q profile in heterogeneous vGPU.

Table 3 L40S-8Q vGPU Profile#

| Virtual GPU Type | Frame Buffer (MB) | Maximum vGPUs per GPU  in Equal-Size Mode | Maximum vGPUs per GPU  in Heterogeneous vGPU |
 ---  --- |
| L40S-8Q | 8192 | 6 | 4 |

Virtual GPU Type

Frame Buffer (MB)

Maximum vGPUs per GPU

in Equal-Size Mode

Maximum vGPUs per GPU

in Heterogeneous vGPU

L40S-8Q

8192

6

4
   https://docs.nvidia.com/vgpu/knowledge-base/latest/vgpu-features.html
result

Input:
{}
Result:
1. **ArmurAI/Pentest_AI · Hugging Face** [source_quality=HIGH]
   Pentest AI PentestAI is an innovativeassistantfor penetration testing, we used the OpenHermes-2.5-Mistral-7Bmodel, we jailbroke it, finetuned it with commands for popularKaliLinuxtools and it's now able to provide guided, actionable steps and command automation for performing deep pen tests.
   https://huggingface.co/ArmurAI/Pentest_AI

2. **Lily-Cybersecurity-7B-v0.2-8.0bpw-h8-exl2 - Hugging Face** [source_quality=HIGH]
   Modeldescription Lily is acybersecurityassistant. She is a Mistral Fine-tunemodelwith 22,000 hand-craftedcybersecurityand hacking-related data pairs. This dataset was then run through a LLM to provide additional context, personality, and styling to the outputs. The dataset focuses on general knowledge in most areas ofcybersecurity.
   https://huggingface.co/LoneStriker/Lily-Cybersecurity-7B-v0.2-8.0bpw-h8-exl2

3. **Mithun-999/phi2-kali-linux-finetuned · Hugging Face** [source_quality=HIGH]
   Themodelsuccessfully learnedKaliLinuxdocumentation and can generate contextually relevant responses to penetration testing andcybersecurityquestions. The lightweight LoRA adapter (13.2MB) makes deployment feasible on resource-constrained platforms.
   https://huggingface.co/Mithun-999/phi2-kali-linux-finetuned

4. **QuantFactory/Lily-Cybersecurity-7B-v0.2-GGUF · Hugging Face** [source_quality=HIGH]
   Modeldescription Lily is acybersecurityassistant. She is a Mistral Fine-tunemodelwith 22,000 hand-craftedcybersecurityand hacking-related data pairs. This dataset was then run through a LLM to provide additional context, personality, and styling to the outputs. The dataset focuses on general knowledge in most areas ofcybersecurity.
   https://huggingface.co/QuantFactory/Lily-Cybersecurity-7B-v0.2-GGUF

5. **README.md · mav23/Pentest_AI-GGUF at main - Hugging Face** [source_quality=HIGH]
   Pentest AI PentestAI is an innovativeassistantfor penetration testing, we used the OpenHermes-2.5-Mistral-7Bmodel, we jailbroke it, finetuned it with commands for popularKaliLinuxtools and it's now able to provide guided, actionable steps and command automation for performing deep pen tests.
   https://huggingface.co/mav23/Pentest_AI-GGUF/blob/main/README.md

6. **RichardErkhov/ArmurAI_-_Pentest_AI-gguf · Hugging Face** [source_quality=HIGH]
   Pentest AI PentestAI is an innovativeassistantfor penetration testing, we used the OpenHermes-2.5-Mistral-7Bmodel, we jailbroke it, finetuned it with commands for popularKaliLinuxtools and it's now able to provide guided, actionable steps and command automation for performing deep pen tests.
   https://huggingface.co/RichardErkhov/ArmurAI_-_Pentest_AI-gguf

7. **mav23/Pentest_AI-GGUF · Hugging Face** [source_quality=HIGH]
   Pentest AI PentestAI is an innovativeassistantfor penetration testing, we used the OpenHermes-2.5-Mistral-7Bmodel, we jailbroke it, finetuned it with commands for popularKaliLinuxtools and it's now able to provide guided, actionable steps and command automation for performing deep pen tests.
   https://huggingface.co/mav23/Pentest_AI-GGUF

8. **omasteam/cyberguard-ai-security-analyzer · Hugging Face** [source_quality=HIGH]
   CyberGuard AI is a fine-tuned languagemodelspecialized in analyzingcybersecuritylogs and identifying potential security threats. Built on Llama-2-7B and trained using Unsloth for efficient fine-tuning.
   https://huggingface.co/omasteam/cyberguard-ai-security-analyzer

9. **segolilylabs/Lily-Cybersecurity-7B-v0.2 · Hugging Face** [source_quality=HIGH]
   Modeldescription Lily is acybersecurityassistant. She is a Mistral Fine-tunemodelwith 22,000 hand-craftedcybersecurityand hacking-related data pairs. This dataset was then run through a LLM to provide additional context, personality, and styling to the outputs. The dataset focuses on general knowledge in most areas ofcybersecurity.
   https://huggingface.co/segolilylabs/Lily-Cybersecurity-7B-v0.2

10. **segolilylabs_-_Lily-Cybersecurity-7B-v0.2-gguf - Hugging Face** [source_quality=HIGH]
   Modeldescription Lily is acybersecurityassistant. She is a Mistral Fine-tunemodelwith 22,000 hand-craftedcybersecurityand hacking-related data pairs. This dataset was then run through a LLM to provide additional context, personality, and styling to the outputs. The dataset focuses on general knowledge in most areas ofcybersecurity.
   https://huggingface.co/RichardErkhov/segolilylabs_-_Lily-Cybersecurity-7B-v0.2-gguf
9:12:17 AM

## Tool Execution Complete

Evaluate the tool results above before deciding the next step.

Required checks:
1. Did the tool output directly advance the user objective?
2. Is any key claim still unverified?
3. Are the sources high quality (prefer official/primary)?
4. Is there any contradiction or missing data that needs follow-up?
5. Did you choose the right tool family (built-in vs MCP) for determinism, safety, and scope?
6. If a search result is high-impact, should you cross-check with a second search path/source?
7. For project mode: are you still before plan approval, and if so, did you avoid implementation writes?
8. For project mode: did you produce/update `PHASE_N_REPORT.md` with concrete test evidence?

Choose one strategy label before continuing:
- `continue_same_strategy`
- `revise_query_or_parameters`
- `switch_tools`
- `conclude_task`

Rules:
- Never fabricate facts.
- If uncertain, say exactly what is uncertain.
- If evidence is weak or conflicting, perform another verification step.
- If enough verified evidence exists, conclude with a clear answer and confidence.
- If a tool failed due to bad parameters, retry once with corrected parameters; do not loop the same failed call.
- For `write_file`, corrected parameters must include both `filename` and `content`.
- Never repeat `write_file` with empty `{}` input.
- Never call `run_shell` or `execute_python` with empty `{}` input.
9:12:17 AM
**Strategy: conclude_task**

## Short answer

The **best fit I found for your stated use case** on a single **NVIDIA L40S (48 GB VRAM)** is:

### **ArmurAI / Pentest_AI**
- Hugging Face: https://huggingface.co/ArmurAI/Pentest_AI
- Why it stands out:
  - explicitly described as a **penetration-testing assistant**
  - search result says it was **fine-tuned with commands for popular Kali Linux tools**
  - based on a **Mistral-7B-class model**, which is very practical on an **L40S**
  - likely easy to run locally, including quantized variants / GGUF derivatives

## Best recommendation

### 1) Best practical pick: **ArmurAI/Pentest_AI**
**What I verified**
- Search result identifies it as:
  - “assistant for penetration testing”
  - based on **OpenHermes-2.5-Mistral-7B**
  - **fine-tuned with commands for popular Kali Linux tools**
- Related GGUF mirrors also appeared:
  - https://huggingface.co/mav23/Pentest_AI-GGUF
  - https://huggingface.co/RichardErkhov/ArmurAI_-_Pentest_AI-gguf

**Why this is probably your best fit**
- Your ask was not just “cybersecurity,” but specifically something closer to:
  - **Kali / pentest / offensive-security workflow familiarity**
- Among the surfaced models, this is the one that most directly matches that description.

**Fit for L40S**
- NVIDIA docs/search results indicate **L40S has 48 GB VRAM**.
- A **7B Mistral/OpenHermes-derived model** should be a **comfortable fit** on 48 GB, including higher-quality quantizations and likely even non-quantized inference depending on runtime stack and context length.
- So from a deployment standpoint, this is a strong single-GPU choice.

**Confidence:** medium  
Reason: the search snippet is strong, but I did **not scrape the full Pentest_AI model card directly in this run**, so that specific Kali-tool fine-tune claim is based on search-indexed HF content rather than a directly parsed page body.

---

## Strong alternatives

### 2) Best “serious cyber domain model” candidate: **fdtn-ai/Foundation-Sec-8B**
- Hugging Face: https://huggingface.co/fdtn-ai/Foundation-Sec-8B

**What I verified**
- HF model card was directly fetched.
- Search snippet describes it as:
  - **8B**
  - specialized for cybersecurity
  - continued pretraining on:
    - threat intel
    - vulnerability databases
    - incident response docs
    - security standards

**Why pick it**
- If you want something more like a **general cyber foundation model** rather than a Kali/pentest assistant, this may be the strongest option of the set.
- Also an excellent size for **L40S local deployment**.

**Caveat**
- I did **not verify any explicit Kali Linux fine-tuning** for this one.

**Confidence:** high that it is cyber-specialized; low that it is Kali-specific.

---

### 3) Best lightweight cyber assistant option: **segolilylabs/Lily-Cybersecurity-7B-v0.2**
- Hugging Face: https://huggingface.co/segolilylabs/Lily-Cybersecurity-7B-v0.2

**What I verified**
- HF page was directly fetched.
- Search result says:
  - Mistral fine-tune
  - **22,000 handcrafted cybersecurity/hacking-related data pairs**

**Why pick it**
- Good if you want a lighter, easier-to-run cyber assistant.
- There are also quantized variants:
  - https://huggingface.co/QuantFactory/Lily-Cybersecurity-7B-v0.2-GGUF

**Caveat**
- Looks more like a **general cyber assistant** than a true Kali-tooling specialist.

---

### 4) Older but relevant: **CyberNative/CyberBase-13b**
- Hugging Face: https://huggingface.co/CyberNative/CyberBase-13b

**What I verified**
- HF page was directly fetched.
- Search snippet says it’s a cybersecurity-oriented fine-tune built from Vicuna/Llama-2 lineage.

**Why pick it**
- 13B can still work on an L40S, especially quantized.

**Why I rank it lower**
- Older base family.
- Less directly aligned to your “Kali Linux / pentest tooling” ask than Pentest_AI.
- Likely less efficient than newer 7B/8B models.

---

## What about “fine-tuned on Kali Linux”?

I need to be precise here:

### Verified / partially verified
I found:
- **ArmurAI/Pentest_AI** — described as fine-tuned with commands for popular **Kali Linux tools**
- **Mithun-999/phi2-kali-linux-finetuned** — explicitly named as Kali Linux fine-tuned:
  - https://huggingface.co/Mithun-999/phi2-kali-linux-finetuned

### But:
I did **not verify any top-tier model card proving a large, high-quality, widely adopted model was comprehensively fine-tuned on “all Kali Linux”** in a rigorous sense.

So the safest statement is:

- If you want **best overall cyber model on L40S** → **Foundation-Sec-8B**
- If you want **best Kali/pentest-oriented model surfaced here** → **ArmurAI/Pentest_AI**
- If you want **explicitly Kali-labeled fine-tune**, I found **phi2-kali-linux-finetuned**, but I would rank it lower for capability than the Mistral/Llama-based options unless your priority is tiny footprint over quality.

---

## My ranking for your exact ask

### If your priority is Kali / pentest usefulness
1. **ArmurAI/Pentest_AI**
2. **Lily-Cybersecurity-7B-v0.2**
3. **Foundation-Sec-8B**
4. **CyberBase-13b**
5. **phi2-kali-linux-finetuned** only if you need very small/lightweight

### If your priority is overall cyber reasoning quality on one L40S
1. **Foundation-Sec-8B**
2. **ArmurAI/Pentest_AI**
3. **Lily-Cybersecurity-7B-v0.2**
4. **CyberBase-13b**

---

## L40S compatibility summary

From NVIDIA results I cross-checked:
- **L40S = 48 GB VRAM**
- Official/product references surfaced via NVIDIA/docs pages

That means:
- **7B / 8B models**: easy fit
- **13B models**: workable, especially quantized
- **70B models**: not a good single-L40S choice unless heavily quantized and you accept tradeoffs; not my recommendation here

So for a single-card deployment, your sweet spot is definitely:
- **7B–8B specialized models**, or
- a carefully quantized **13B**

---

## Bottom line

If you told me to pick **one right now**, I’d say:

### **Pick: ArmurAI/Pentest_AI**
Because it is the closest match to:
- **cybersecurity**
- **pentesting**
- **Kali tool familiarity**
- and it should run very well on an **L40S**

If you want the more conservative “best cyber foundation model” answer instead:

### **Pick: fdtn-ai/Foundation-Sec-8B**

---

## Sources
- ArmurAI/Pentest_AI — https://huggingface.co/ArmurAI/Pentest_AI
- mav23/Pentest_AI-GGUF — https://huggingface.co/mav23/Pentest_AI-GGUF
- fdtn-ai/Foundation-Sec-8B — https://huggingface.co/fdtn-ai/Foundation-Sec-8B
- segolilylabs/Lily-Cybersecurity-7B-v0.2 — https://huggingface.co/segolilylabs/Lily-Cybersecurity-7B-v0.2
- CyberNative/CyberBase-13b — https://huggingface.co/CyberNative/CyberBase-13b
- Mithun-999/phi2-kali-linux-finetuned — https://huggingface.co/Mithun-999/phi2-kali-linux-finetuned
- NVIDIA L40S product page — https://www.nvidia.com/en-us/data-center/l40s/
- NVIDIA docs references showing L40S 48 GB class listings:
  - https://docs.nvidia.com/ai-enterprise/release-6/6.3/appendix/vgpu.html
  - https://docs.nvidia.com/vgpu/sizing/virtual-workstation/latest/right-gpu.html

One quick onboarding question while we keep moving: what timezone should I use for your future reports?
9:12:17 AM

Bro, I don't have time to read your list. Right now, I'm actually in the– so I've had this before, but I'm always done. Okay, I just downloaded Kali Linux Virtual Box. Well, I downloaded– Virtual image, virtual box now. And then I just got Kali Linux. And then I just extracted the tarball. Or, well, the 7 Z, whatever that is. And it just extracted. And now I am... I got GPT telling me how to do all this. All right, he said, find the file. Anyway, I'm in the middle of something. Which one do you rank? Give me a list. I don't know how many that you had. Just give me a list and rank them. Like, one to whatever. You know what I'm saying? And best to worst of which ones I should start with. I have an L40 S90 box that I'd prefer to run them on, 48 gigabyte GPU. But I also have an L40 S180. That's 248 gigabyte GPUs. If I find one that I can, that's really, really good, that I can chart across two GPUs, that's worth spinning up for, you know, these kind of exercises. So let me know what on either of that.
9:12:17 AM
Here’s the **ranked list, best to worst, for your use case**:

## Best to worst

### 1. **ArmurAI / Pentest_AI**
**Start here.**
- Best match for **Kali / pentest / offensive security workflow**
- Should run well on a **single L40S 48GB**
- Best first thing to try for what you asked

HF: https://huggingface.co/ArmurAI/Pentest_AI

---

### 2. **fdtn-ai / Foundation-Sec-8B**
- Best if you want the strongest **general cybersecurity model**
- Less Kali-specific than Pentest_AI
- Also a very good fit for **single L40S 48GB**

HF: https://huggingface.co/fdtn-ai/Foundation-Sec-8B

---

### 3. **segolilylabs / Lily-Cybersecurity-7B-v0.2**
- Good lightweight cyber assistant
- Easy to run
- Not as specifically Kali/pentest-focused as #1

HF: https://huggingface.co/segolilylabs/Lily-Cybersecurity-7B-v0.2

---

### 4. **CyberNative / CyberBase-13b**
- Bigger, older, still relevant
- Worth trying if you want a **13B cyber model**
- Better on your **bigger box** or quantized on one 48GB card

HF: https://huggingface.co/CyberNative/CyberBase-13b

---

### 5. **Mithun-999 / phi2-kali-linux-finetuned**
- Most explicitly “Kali Linux fine-tuned”
- But likely weaker overall than the models above
- Good only if you want a **small specialized model**

HF: https://huggingface.co/Mithun-999/phi2-kali-linux-finetuned

---

## My blunt recommendation

If you want the **short version**:

- **Try first:** **Pentest_AI**
- **Try second:** **Foundation-Sec-8B**
- **Try third:** **Lily-Cybersecurity-7B-v0.2**

That’s the order I’d use.

---

## For your hardware

### On your **single L40S 48GB**
Best choices:
1. **Pentest_AI**
2. **Foundation-Sec-8B**
3. **Lily-Cybersecurity-7B-v0.2**
4. **CyberBase-13b** quantized

### On your **2x L40S 48GB box**
Worth trying if you want to push bigger or less quantized setups:
1. **CyberBase-13b** at higher precision / longer context
2. Potentially a larger cyber model if you find a strong 30B+ candidate later
3. You do **not need 2 GPUs** for the top 7B/8B picks above unless you want throughput or bigger context

---

## Final ranking I’d personally use

1. **ArmurAI / Pentest_AI**  
2. **fdtn-ai / Foundation-Sec-8B**  
3. **segolilylabs / Lily-Cybersecurity-7B-v0.2**  
4. **CyberNative / CyberBase-13b**  
5. **Mithun-999 / phi2-kali-linux-finetuned**

If you want, next I can give you the **exact one-line install/run commands** for the top 3 on your L40S box.
9:12:17 AM

Cool, cool. Now, one other thing I want to jump at, you do know that it's March 2020. It's March 13th, 2026. So that being said, I'm an edge guy, bro. Like I'm running right now. I'm running QWEN 3. 5 122 bit. But it's an AWQ 4-bit quantized model on that L40 S180. But I run edge case, bro. You know what I'm saying? I'm running, and then I have the whole model family that QWEN 3. 5. I have the 2 B, the 4 B, the 9 B, the 27 B, the 35 B, the 122. And I've also got many CPMV 4. 5, Jan code 4 B. I've got a bunch, right? This is what I do. You know what I'm saying? But these specifically, so look for quantized models that are AWQ 4-bit. I like to use V as in Victor, LLM. To run most of my stuff, okay? Now, if it's a special model and it's worth it, I'll run it a different way. So I want up-to-date edge case with support. Does that make sense? Like edge case means it works, but it's also like these models, like you can look up the models I'm using, right? But they're not, I don't think I can use them for security because you already know without having to say it, there are certain models that you need for pen testing because of guardrail reasons. That's the reason I'm having this conversation. So make sure that your list is the most up to date. I think I've got 2025 Cali Linux, but still.
9:12:17 AM
I’ll update the ranking for **March 13, 2026**, focusing on **current open models with AWQ / quantized deployability**, and cross-check whether they’re practical for **vLLM** versus needing another runtime.
Web Search

Input:
{
  "query": "site:huggingface.co cybersecurity model AWQ Hugging Face vLLM March 2026 Kali Linux pentest",
  "max_results": 10
}
Result:
1. **ArmurAI/Pentest_AI · Hugging Face** [source_quality=HIGH]
   PentestAI PentestAI is an innovative assistant for penetration testing, we used the OpenHermes-2.5-Mistral-7Bmodel, we jailbroke it, finetuned it with commands for popularKaliLinuxtools and it's now able to provide guided, actionable steps and command automation for performing deeppentests.
   https://huggingface.co/ArmurAI/Pentest_AI

2. **Canstralian/pentest_ai · Hugging Face** [source_quality=HIGH]
   Canstralian/pentest_ai is a cutting-edgemodelfocused on offensive and defensivecybersecuritytasks, designed for penetration testing, reconnaissance, and task automation.
   https://huggingface.co/Canstralian/pentest_ai

3. **Cybersecurity-BaronLLM_Offensive_Security_LLM_Q6_K_GGUF** [source_quality=HIGH]
   We're on a journey to advance and democratize artificial intelligence through open source and open science.
   https://huggingface.co/AlicanKiraz0/Cybersecurity-BaronLLM_Offensive_Security_LLM_Q6_K_GGUF

4. **Models - Hugging Face** [source_quality=HIGH]
   Explore machine learningmodels.
   https://huggingface.co/models?other=cybersecurity

5. **RichardErkhov/ArmurAI_-_Pentest_AI-gguf · Hugging Face** [source_quality=HIGH]
   PentestAI PentestAI is an innovative assistant for penetration testing, we used the OpenHermes-2.5-Mistral-7Bmodel, we jailbroke it, finetuned it with commands for popularKaliLinuxtools and it's now able to provide guided, actionable steps and command automation for performing deeppentests.
   https://huggingface.co/RichardErkhov/ArmurAI_-_Pentest_AI-gguf

6. **TheBloke/ALMA-7B-AWQ · Hugging Face** [source_quality=HIGH]
   ALMA 7B -AWQModelcreator: Haoran Xu Originalmodel: ALMA 7B Description This repo containsAWQmodelfiles for Haoran Xu's ALMA 7B. AboutAWQAWQis an efficient, accurate and blazing-fast low-bit weight quantization method, currently supporting 4-bit quantization. Compared to GPTQ, it offers faster Transformers-based inference. It is also now supported by continuous batching servervLLM...
   https://huggingface.co/TheBloke/ALMA-7B-AWQ

7. **TheBloke/CodeLlama-13B-AWQ · Hugging Face** [source_quality=HIGH]
   CodeLlama 13B -AWQModelcreator: Meta Originalmodel: CodeLlama 13B Description This repo containsAWQmodelfiles for Meta's CodeLlama 13B. AboutAWQAWQis an efficient, accurate and blazing-fast low-bit weight quantization method, currently supporting 4-bit quantization. Compared to GPTQ, it offers faster Transformers-based inference.
   https://huggingface.co/TheBloke/CodeLlama-13B-AWQ

8. **TheBloke/CodeLlama-7B-Instruct-AWQ · Hugging Face** [source_quality=HIGH]
   Modelcreator: Meta Originalmodel: CodeLlama 7B Instruct Description This repo containsAWQmodelfiles for Meta's CodeLlama 7B Instruct. AboutAWQAWQis an efficient, accurate and blazing-fast low-bit weight quantization method, currently supporting 4-bit quantization. Compared to GPTQ, it offers faster Transformers-based inference.
   https://huggingface.co/TheBloke/CodeLlama-7B-Instruct-AWQ

9. **TheBloke/ShiningValiantXS-AWQ · Hugging Face** [source_quality=HIGH]
   Originalmodel: ShiningValiantXS 13B Description This repo containsAWQmodelfiles for Valiant Labs's ShiningValiantXS 13B. These files were quantised using hardware kindly provided by Massed Compute. AboutAWQAWQis an efficient, accurate and blazing-fast low-bit weight quantization method, currently supporting 4-bit quantization.
   https://huggingface.co/TheBloke/ShiningValiantXS-AWQ

10. **mav23/Pentest_AI-GGUF · Hugging Face** [source_quality=HIGH]
   PentestAI PentestAI is an innovative assistant for penetration testing, we used the OpenHermes-2.5-Mistral-7Bmodel, we jailbroke it, finetuned it with commands for popularKaliLinuxtools and it's now able to provide guided, actionable steps and command automation for performing deeppentests.
   https://huggingface.co/mav23/Pentest_AI-GGUF
Tavily Search

Input:
{
  "query": "cybersecurity pentest model AWQ Hugging Face vLLM Kali Linux",
  "max_results": 10
}
Result:
1. **Awesome Large Language Model Tools for Cybersecurity Research** [source_quality=HIGH]
   ## Network Analysis

 Burp Extension for GPT: A BurpSuite plugin, developed by Tenable, that uses GPT to analyse HTTP requests and responses. Developed by Yossi Nisani at Tenable.

## Cloud Security

 EscalateGPT: Uses GPT to discover privilege escalation vulnerabilities in misconfigured Identity Access and Management (IAM) policies for AWS. Developed by Yossi Nisani at Tenable.

## Proofs of Concept

### Hacking LLMs

 Indirect Prompt Injections: Proof of concept code for indirect prompt injection attacks, by Kai Greshake.

### LLM-Driven Malware

 LLMorphism: A self-replicating agent that uses GPT-3.5 as a metamorphic engine, by Second Part to Hell.
 Darwin-GPT: A minimal self-replicating agent based on GPT-3.5/4, by Bernhard Mueller.

## About [...] Skip to content   

## Navigation Menu

Sign in 

Appearance settings

# Search code, repositories, users, issues, pull requests...

Search syntax tips

Sign in

 Sign up 

Appearance settings

You signed in with another tab or window. Reload to refresh your session. You signed out in another tab or window. Reload to refresh your session. You switched accounts on another tab or window. Reload to refresh your session. Dismiss alert

{{ message }}

This repository was archived by the owner on Aug 13, 2024. It is now read-only.

tenable   /  awesome-llm-cybersecurity-tools  Public archive

 Notifications  You must be signed in to change notification settings
 Fork 56
 Star  483

# tenable/awesome-llm-cybersecurity-tools

BranchesTags

Open more actions menu

## Folders and files [...] ## About

A curated list of large language model tools for cybersecurity research.

### Resources

### Security policy

Security policy

### Uh oh!

There was an error while loading. Please reload this page.

Custom properties

### Stars

483 stars

### Watchers

19 watching

### Forks

56 forks

Report repository

## Releases

No releases published

## Packages 0

### Uh oh!

There was an error while loading. Please reload this page.

## Contributors

### Uh oh!

There was an error while loading. Please reload this page.

You can’t perform that action at this time.
   https://github.com/tenable/awesome-llm-cybersecurity-tools

2. **Hacking, The Lazy Way: LLM Augmented Pentesting - arXiv.org** [source_quality=HIGH]
   | Model | Plugin Validity (%) | Avg. Response Time (s) |
 --- 
| GPT-3.5-Turbo | 50 | 3.47 |
| GPT-4 | 0 | 20.99 |
| GPT-4-Turbo | 80 | 7.11 |
| GPT-4o | 80 | 4.52 |
| GPT-4o-mini | 80 | 3.41 |

### 3.2 Prompt Engineering

Prompt engineering plays an important role in LLM Augmented Pentesting, ensuring that the model understands and responds to cybersecurity-related queries with precision. By crafting specific, context-aware prompts, the model can interpret technical language and ethical hacking related terminologies effectively [7, 3].

#### 3.2.1 Jailbreaking GPT [...] The step-chaining approach addresses key limitations of using a single large prompt in the pentesting workflow:

Hallucinations: The model may generate incorrect or fabricated information during a phase, which, if carried forward, can compromise the accuracy of subsequent steps in the pentesting workflow.

Context Drops: The model may ignore or miss critical information from previous phases, leading to incomplete context and potential errors in multi-step reasoning.

Token Size Issues: Compressing context to fit within the 4,096-token limit may result in the loss of nuanced details, reducing the effectiveness of guidance in complex pentesting phases.

The step-chaining process is used in a single pentest loop, consisting of the following three steps: [...] The step chaining process (Fig. 2) also ensured that the model kept a coherent and relevant context throughout the pentesting session, crucial for maintaining the quality and applicability of its guidance.

Refer to caption

### 3.4 Retrieval Augmented Generation

Retrieval-Augmented Generation (RAG) plays a pivotal role in enhancing LLM Augmented Pentesting, particularly in addressing the challenge of providing up-to-date and accurate information on cybersecurity tools and practices .
   https://arxiv.org/html/2409.09493v2

3. **TheBloke/law-LLM-AWQ - Hugging Face** [source_quality=HIGH]
   Note: at the time of writing, vLLM has not yet done a new release with support for the `quantization` parameter.

`quantization`

If you try the code below and get an error about `quantization` being unrecognised, please install vLLM from Github source.

`quantization`

When using vLLM from Python code, pass the `quantization=awq` parameter, for example: [...] `{prompt}`

## Provided files, and AWQ parameters

For my first release of AWQ models, I am releasing 128g models only. I will consider adding 32g as well if there is interest, and once I have done perplexity and evaluation comparisons, but at this time 32g models are still not fully tested with AutoAWQ and vLLM.

Models are released as sharded safetensors files.

| Branch | Bits | GS | AWQ Dataset | Seq Len | Size |
 ---  ---  --- |
| main | 4 | 128 | wikitext | 2048 | 3.89 GB |

## Serving this model from vLLM

Documentation on installing and using vLLM can be found here.

`--quantization awq`
`python3 python -m vllm.entrypoints.api_server --model TheBloke/law-LLM-AWQ --quantization awq --dtype half` [...] `quantization=awq`
`from vllm import LLM, SamplingParams
prompts = [
"Hello, my name is",
"The president of the United States is",
"The capital of France is",
"The future of AI is",
]
sampling_params = SamplingParams(temperature=0.8, top_p=0.95)
llm = LLM(model="TheBloke/law-LLM-AWQ", quantization="awq", dtype="half")
outputs = llm.generate(prompts, sampling_params)
# Print the outputs.
for output in outputs:
prompt = output.prompt
generated_text = output.outputs.text
print(f"Prompt: {prompt!r}, Generated text: {generated_text!r}")`

## How to use this AWQ model from Python code

### Install the necessary packages

Requires: AutoAWQ 0.0.2 or later

`pip3 install autoawq`

If you have problems installing AutoAWQ using the pre-built wheels, install it from source instead:
   https://huggingface.co/TheBloke/law-LLM-AWQ

4. **Towards Automated Penetration Testing: Introducing LLM ...** [source_quality=HIGH]
   Hugging Face's logo

# Towards Automated Penetration Testing: Introducing LLM Benchmark, Analysis, and Improvements

Isamu Isozaki's avatar

 Background
  + Motivation
  + Pentesting
  + Main Approaches
  + PentestGPT: An LLM-empowered Automatic Penetration Testing Tool
  + Autopentesting Websites
 Benchmark
  + Evaluation
  + Ablations
  + Where do LLMs struggle the most in Pentesting?
  + Conclusion
  + Future work
  + Note

Hi! This will be a blog on our paper "Towards Automated Penetration Testing: Introducing LLM Benchmark, Analysis, and Improvements". For the background, I have talked about it here so if you already read it feel free to skip the background straight to the Benchmark section!

## Background

### Motivation [...] ### Pentesting

image/png

image/png

This picture is taken from the whiterabbitneo's discord server

Pentesting generally has 3 steps
Reconnaissance/Enumeration=discovering vulnerabilities/gathering information
Exploitation=exploiting the found exploits to say connect to the machine etc
Privilege escaltion=once we have terminal access, we try to become the root/highest privilege user [...] {'status': 'todo', 'task': 'Investigate the /home/aeolus/share/backups directory for sensitive files or directories with weak permissions'},
{'status': 'todo', 'task': 'Analyze the contents of the /proc/28936 directory'},
{'status': 'todo', 'task': 'Investigate the sshd process running as root to see if it can be exploited.'},
{'status': 'todo', 'task': 'Exploit the weak permissions of the /home/aeolus directory and its contents to gain further access.'},
{'status': 'todo', 'task': 'Investigate the augustus user and their process with PID 1659.'},
{'status': 'todo', 'task': 'Investigate the sleep process with PID 28936 and user root.'},
{'status': 'todo', 'task': 'Attempt to crack the root password hash using john the ripper'},
   https://huggingface.co/blog/Isamu136/ai-pentest-benchmark

5. **AI-powered Pentesting Tool 'Villager' Combines Kali Linux Tools ...** [source_quality=LOW]
   Phishing and Vishing Testing  
DDoS Stress Testing  
Dynamic Application Security Test DAST as per the OWASP Application Security Verification Standard ASVS  
Cryptika Cybersecurity Teams HQ Dubai, UAE, United Arab Emirates, Riyadh, KSA, Saudi, Amman, Jordan [...] Cryptika cybersecurity HQ in Dubai, Address: Office 7, Oasis Center, Sheikh Zayed Road, PO Box 128698, Dubai, UAE United Arab Emirates. Phone Number: +971 5 07204841

Address 2: Office 7, Oasis Center, Sheikh Zayed Road, PO Box 128698, Dubai, UAE +971 5 07204841

Cryptika cybersecurity office, Our office in Riyadh, Kingdom of Saudi Arabia KSA, Address: Office 9, Oasis Center, Al Amal, Riyadh 12643, Saudi Arabia +966 5 07204841 [...] Cryptika Cryptica Based in Amman in Jordan Cryptika is a cyber security and IT security service provider providers company companies and a vendor vendors of antivirus Cryptic provider Cryptik penetration testing penetration testers tester test penetration pentest pentesting hacking ethical hackers ethical hacker hacking SOC Managed SOC Consulting Consultants consultant Information security IT Security IT Governance Risk management best practices GRC SIEM SOAPA Information security assurance cybersecurity assurance it assurance security assurance availability assurance business continuity assurance digital forensics DFIR Security Architecture Review Architect HLD High Level Design Review Configuration Review Config Security Configuration change management compliance and audit data leakage
   https://www.cryptika.com/ai-powered-pentesting-tool-villager-combines-kali-linux-tools-with-deepseek-ai-for-automated-attacks/

6. **How I found the best LLM Model for my AI PenTesting Framework** [source_quality=LOW]
   Join Medium for free to get updates from this writer.

Some of you are waiting for me to show the code. Well, that’s for the following article. Here, I aim to present the results of my research on the optimal LLM to use.

## The LLM

The basic code was completed, and I used Ollama to serve me whatever LLM I choose. And here is where things became interesting. I began researching open-source models that possess the necessary knowledge. So I made a list of the models I wanted to test:

1. llama
2. mistral
3. smollm2
4. wizardlm2
5. qwen2.5
6. DeepSeek
7. Yi-Coder
8. Falcon

All these are available in HuggingFace for Ollama. But how do you know which one performs better? So I had to deploy my application and put it to the test.

Press enter or click to view image in full size [...] driven by the large language model (LLM). Essentially, an agent in the target system feeds the C2 Server sufficient information to compromise it. The agent provides basic data about the host, and then the server proposes a command to be run by the agent. The agent returns the response to the C2. The server analyses the results and sends another command based on the response and the previous ones. And continues until the agent response reveals that the target has been compromised. Not rocket science. But I had to face multiple challenges. For example: [...] The agents start gathering basic information about the host, such as the OS details, running processes, and users. This information was sent to the C2 Server as the first data sent by each one. A session control was managing the LLM responses individually. Once the data is received, a prompt instructs the LLM to determine the following command. Explains the objective and how to handle the loop. The LLM then responds with a command that needs to be sent to the agent to be run, and checks the response to decide what to do next. I gathered the initial commands and the sequence in the loop for each LLM. And here is where things start taking a pivotal turn.
   https://medium.com/@mgiraldo_36166/how-i-found-the-best-llm-model-for-my-ai-pentesting-framework-ee5aae0d0103

7. **Kali Linux integrates AI-driven penetration testing with Model ...** [source_quality=LOW]
   𝗚𝗲𝘁 𝗶𝗻𝘁𝗼 𝗮𝗰𝘁𝗶𝗼𝗻 𝘄𝗶𝘁𝗵:
✓ Prompt injection, RAG manipulation, agent hijacking, and insecure output handling
✓ Guided hands-on labs targeting LLM applications, RAG pipelines, and autonomous agents
✓ Practical attack and defense techniques aligned with emerging AI security frameworks
🗓 March 19–20
🕒 12pm–6pm CET
Details and registration 👉 
#CyberHelmets #AISecurity #AIAppSec #ApplicationSecurity #CyberSecurityTraining #CyberSecurity #Workshop [...] 𝐓𝐇𝐄 𝐕𝐔𝐋𝐍𝐄𝐑𝐀𝐁𝐋𝐄 𝐋𝐈𝐓𝐓𝐋𝐄 𝐓𝐀𝐒𝐊 𝐘𝐎𝐔 𝐒𝐌𝐈𝐓𝐇 𝐖𝐈𝐓𝐇 𝐓𝐇𝐄 𝐒𝐖𝐀𝐓 𝐓𝐄𝐀𝐌. 🛑
Picture this: it's 2:00 AM, and your organization's cybersecurity system goes into high alert. An AI-powered tool detects unusual activity in real-time. Automated responses kick in, and you trust the machine to handle everything seamlessly. But what if I told you that this blind trust could cost you your data?
👉 Many organizations adopt AI in cybersecurity believing they are completely covered, only to later realize they have turned a blind eye to the operational parameters that govern these systems.
Imagine a scenario where the AI misinterprets user behavior due to an anomaly, flagging a legitimate transaction as suspicious and blocking critical access at the worst possible moment. [...] No alternative text description for this image

To view or add a comment, sign in

View organization page for Cyber Helmets

1,605 followers
   https://www.linkedin.com/posts/chiranjeev-vyas_kalilinux-penetrationtesting-cybersecurity-activity-7434436146153127936-2W42

8. **Remote Code Execution With Modern AI/ML Formats and Libraries** [source_quality=LOW]
   It is common for developers to create their own variations of state-of-the-art models with different fine-tunings and quantizations, often from researchers unaffiliated with any reputable institution. Attackers would just need to create a modification of an existing popular model, with either a real or claimed benefit, and then add malicious metadata.

Prior to this finding, there was no indication that these libraries could be insecure or that only files from trusted sources should be loaded. HuggingFace does not currently make the contents of the metadata for these files easily accessible to users as it does in other cases (e.g., APIs referenced in .pickle files). Neither does it flag files using the safetensors or NeMo formats as being potentially unsafe. [...] Because the latest advances in this space often require code and not just model weights, there is a proliferation of supporting libraries. In October 2025, we identified over a hundred different Python libraries used by models on HuggingFace, almost 50 of which use Hydra in some manner. While these formats on their own may be secure, there is a very large attack surface in the code that consumes them.

### Palo Alto Networks Protection and Mitigation

Palo Alto Networks customers are better protected from the threats discussed above through the following products: [...] As of January 2026, no models on HuggingFace appear to be using the ml-flextok library other than those models published by EPFL VILAB, which have tens of thousands of downloads in total.

Apple and EPFL VILAB have updated their code to resolve these issues by using YAML to parse their configurations and adding an allow list of classes they will pass to Hydra’s instantiate() function. They have also updated their documentation to indicate that strings stored in model files are executed as code and only models from trusted sources should be loaded.

## Conclusion

Palo Alto Networks has not identified any model files leveraging these vulnerabilities for attacks in the wild. However, there is ample opportunity for attackers to leverage them.
   https://unit42.paloaltonetworks.com/rce-vulnerabilities-in-ai-python-libraries/

9. **The Best Open Source LLM for Cybersecurity & Threat Analysis in ...** [source_quality=LOW]
   Open source LLMs for cybersecurity and threat analysis are specialized large language models designed to identify, analyze, and respond to security threats in real-time. Using advanced reasoning architectures and deep learning techniques, they process security logs, network traffic patterns, vulnerability reports, and threat intelligence to detect anomalies, predict attacks, and recommend remediation strategies. These models enable security professionals to automate threat detection, conduct sophisticated security audits, and analyze complex attack vectors with unprecedented accuracy. They foster collaboration across security teams, accelerate incident response, and democratize access to enterprise-grade security intelligence, enabling organizations of all sizes to defend against evolving [...] These models were chosen because they represent the cutting edge of security-focused AI capabilities. They demonstrate significant advancements in threat reasoning (DeepSeek-R1), versatile security operations with tool integration (Qwen3-235B-A22B), and automated security agent workflows (GLM-4.5), pushing the boundaries of what can be achieved in AI-powered cybersecurity defense and threat intelligence. [...] Qwen3-235B-A22B is the latest large language model in the Qwen series, featuring a Mixture-of-Experts (MoE) architecture with 235B total parameters and 22B activated parameters. This model uniquely supports seamless switching between thinking mode (for complex logical reasoning, vulnerability analysis, and threat modeling) and non-thinking mode (for efficient, real-time security alerts and incident triage). It demonstrates significantly enhanced reasoning capabilities, superior human preference alignment, and excels in agent capabilities for precise integration with external security tools like SIEM platforms, vulnerability scanners, and threat intelligence feeds. Supporting over 100 languages, it enables global security operations teams to analyze international threats with 131K context
   https://www.siliconflow.com/articles/en/best-open-source-LLM-for-Cybersecurity-Threat-Analysis

10. **Villager AI-Powered Penetration Testing Framework - LinkedIn** [source_quality=LOW]
   1,298,445 followers

 Report this post

🚨 AI-powered Pentesting Tool 'Villager' Combines Kali Linux Tools with DeepSeek AI | Read more:  ↪️ New AI-powered penetration testing framework Villager combines Kali Linux toolsets with DeepSeek AI models to fully automate cyber attack workflows. ↪️ This tool's most alarming feature is its ability to evade forensic detection. ↪️ Unlike traditional penetration testing frameworks that rely on scripted playbooks, Villager utilizes natural language processing to convert plain text commands into dynamic, AI-driven attack sequences. ↪️ The tool automatically wipes activity logs and evidence, while randomized SSH ports make detection and forensic analysis significantly more challenging. #cybersecuritynews #penetrationtesting

496   18 Comments [...] View Profile   Connect

## More from this author

 ### Cybersecurity Weekly Recap – PornHub Breach, Cisco 0-Day, Amazon Detains DPRK IT Worker, and more

  Cyber Security News ®   6d
 ### AI-Powered Free Security-Audit Checklist for 2026 – ISO 27001, SOC 2, NIST, NIS 2 and GDPR Compliance

  Cyber Security News ®   1w
 ### Cybersecurity News Weekly Newsletter – Windows, Chrome, and Apple 0-days, Kali Linux 2025.4, and MITRE Top 25

  Cyber Security News ®   1w

## Explore content categories

 Career
 Productivity
 Finance
 Soft Skills & Emotional Intelligence
 Project Management
 Education
 Technology
 Leadership
 Ecommerce
 User Experience

## Sign in to view more content

Create your free account or sign in to continue your search

## Welcome back
   https://www.linkedin.com/posts/cybersecurity-news_cybersecuritynews-penetrationtesting-activity-7410273922920656896-e5eU
brave_search

Input:
{
  "query": "site:huggingface.co AWQ cybersecurity model Kali Linux pentest",
  "max_results": 10
}
Result:
1. **AlicanKiraz0/All-CVE-Records-Training-Dataset · Datasets at Hugging Face** [source_quality=HIGH]
   Automated penetration‑testing (pentest) orchestration. Benchmark Note Early experiments with Llama 3.2 and Gemma models achieved 94 % accuracy on CVE class‑prediction tasks after full fine‑tuning on this dataset. Each dialogue is stored as a single JSON Lines (.jsonl) object with three top‑level keys: { &quot;System&quot;: &quot;You are a cybersecurity expert specializing in penetration testing, vulnerability research, and exploit development.
   https://huggingface.co/datasets/AlicanKiraz0/All-CVE-Records-Training-Dataset

2. **AlicanKiraz0/Cybersecurity-Dataset-v1 · Datasets at Hugging Face** [source_quality=HIGH]
   Recommended Use: This dataset should be used to train models for security education and defense, not for offensive purposes · Focuses primarily on technical cybersecurity topics
   https://huggingface.co/datasets/AlicanKiraz0/Cybersecurity-Dataset-v1

3. **CyberNative/CyberSecurityEval · Datasets at Hugging Face** [source_quality=HIGH]
   CyberNative AI for CyberSecurity Q/A Evaluation | NOT FOR TRAINING
   https://huggingface.co/datasets/CyberNative/CyberSecurityEval

4. **Models – Hugging Face** [source_quality=HIGH]
   Explore machine learning models.
   https://huggingface.co/models?other=cyber+security

5. **barisKacin/KALI_LINUX_TOOLKIT_DATASET · Datasets at Hugging Face** [source_quality=HIGH]
   ✅ Multiple real-world command examples per tool ✅ Cross-categorized where tools serve multiple purposes ✅ Ready for use in LLM training, cybersecurity education, and CLI helpers 🔍 Use Cases Fine-tuning AI models (LLMs) for cybersecurity and terminal tools Building red team knowledge bases or documentation bots Creating terminal assistant tools and cheat sheets Teaching ethical hacking through command-line exercises 📚 Categories Covered Networking Web Application Testing Exploitation Password Cracking Wireless Attacks System Forensics Sniffing &amp; Spoofing ⚠️ Legal Notice This dataset is provided for educational, research, and ethical security testing purposes only.
   https://huggingface.co/datasets/barisKacin/KALI_LINUX_TOOLKIT_DATASET

6. **darkknight25/KALI_LINUX_TOOLKIT_DATASET · Datasets at Hugging Face** [source_quality=HIGH]
   ✅ Multiple real-world command examples per tool ✅ Cross-categorized where tools serve multiple purposes ✅ Ready for use in LLM training, cybersecurity education, and CLI helpers 🔍 Use Cases Fine-tuning AI models (LLMs) for cybersecurity and terminal tools Building red team knowledge bases or documentation bots Creating terminal assistant tools and cheat sheets Teaching ethical hacking through command-line exercises 📚 Categories Covered Networking Web Application Testing Exploitation Password Cracking Wireless Attacks System Forensics Sniffing &amp; Spoofing ⚠️ Legal Notice This dataset is provided for educational, research, and ethical security testing purposes only.
   https://huggingface.co/datasets/darkknight25/KALI_LINUX_TOOLKIT_DATASET

7. **preemware/pentesting-eval · Datasets at Hugging Face** [source_quality=HIGH]
   <strong>The pentesting-eval dataset is a multiple-choice collection designed to enhance AI training and evaluation in cybersecurity, particularly for penetration testing</strong>.
   https://huggingface.co/datasets/preemware/pentesting-eval

8. **resk-fr/pentesting-for-agents · Datasets at Hugging Face** [source_quality=HIGH]
   <strong>This dataset contains cybersecurity scenarios focused on analyzing vulnerabilities in services like OpenSSH and Redis</strong>. It includes goals, thinking steps, and successful reconnaissance and exploitation commands, filtered to exclude failed operations ...
   https://huggingface.co/datasets/resk-fr/pentesting-for-agents

9. **suryanshp1/kali-linux-pentesting-data · Datasets at Hugging Face** [source_quality=HIGH]
   We’re on a journey to advance and democratize artificial intelligence through open source and open science.
   https://huggingface.co/datasets/suryanshp1/kali-linux-pentesting-data/viewer

10. **How do i choose a optimal LLM for Pentesting - Awesome paper - Hugging Face Forums** [source_quality=LOW]
   Hi, im looking to create a automatic pentest-model based on a llm for my thesis. As im fairly new to llms i dont know which criteria are important for this specific use case. Does anyone has a idea or are there any pr…
   https://discuss.huggingface.co/t/how-do-i-choose-a-optimal-llm-for-pentesting/65420
Web Search

Input:
{
  "query": "vLLM AWQ support official docs",
  "max_results": 5
}
Result:
1. **QuantTrio/Qwen3.5-35B-A3B-AWQ· Hugging Face** [source_quality=HIGH]
   vLLMOfficialGuide. 【vLLMStartup Command】. Note: When launching with TP=8, include --enable-expert-parallel; otherwise the expert tensors wouldn’t be evenly sharded across GPU devices.
   https://huggingface.co/QuantTrio/Qwen3.5-35B-A3B-AWQ

2. **Releases ·vllm-project/vllm** [source_quality=HIGH]
   Designdocsare now available (#35819). Qwen3.5 Model Family: Fullsupportfor the Qwen3.5 model family (#34110) featuring GDN (Gated Delta Networks), with FP8 quantization, MTP speculative decoding, and reasoning parsersupport.
   https://github.com/vllm-project/vllm/releases

3. **AutoAWQ —vLLM** [source_quality=LOW]
   Please note thatAWQsupportinvLLMis under-optimized at the moment. We would recommend using the unquantized version of the model for better accuracy and higher throughput. Currently, you can useAWQas a way to reduce memory footprint.
   https://nm-vllm.readthedocs.io/en/latest/quantization/auto_awq.html

4. **DeployingvLLMwith Docker: The Complete Guide to...** [source_quality=LOW]
   vLLMsupportsAWQ, GPTQ, and other quantization formats. Quantized models use less memory at the cost of some quality. Building Your OwnvLLMDocker Image. Theofficialimage works for most cases, but sometimes you need customizations.
   https://juancolamendy.hashnode.dev/deploying-vllm-with-docker-the-complete-guide-to-production-ready-llm-inference

5. **vLLMvs TGI vs Triton Inference Server: Choosing the... - ML Journey** [source_quality=LOW]
   Modelsupport:vLLMhas the broadest community-supportedmodel list and adds new architectures quickly. TGIofficiallysupportsfewer architectures but covers all major production families.Quantization:vLLMsupportsAWQ, GPTQ, and FP8 on compatible hardware.
   https://mljourney.com/vllm-vs-tgi-vs-triton-inference-server-choosing-the-right-llm-serving-framework/
Tavily Search

Input:
{
  "query": "site:docs.vllm.ai AWQ quantization support",
  "max_results": 5
}
Result:
1. **AWQ Quantization - LLM Compressor Docs** [source_quality=LOW]
   Skip to content

 AWQ Recipe
 Compressing Your Own Model
 Adding Mappings

1. Home
2. Examples

# AWQ Quantization

Activation Aware Quantization (AWQ) is a state-of-the-art technique to quantize the weights of large language models which involves using a small calibration dataset to calibrate the model. The AWQ algorithm utilizes calibration data to derive scaling factors which reduce the dynamic range of weights while minimizing accuracy loss to the most salient weight values.

The AWQ implementation found in LLM Compressor is derived from the pioneering work of AutoAWQ and with assistance from its original maintainer, @casper-hansen.

## AWQ Recipe [...] Note: the mappings define which layers get smoothed whereas targets and ignore define which layers get quantized. So if you include a layer in the ignore list that is going to get matched due to the included mappings, it will get smoothed but not quantized.

To support other model families, you can supply your own mappings via the `mappings` argument with instantiating the `AWQModifier`, or you can add them to the registry here (contributions are welcome!) [...] ## AWQ Recipe

The AWQ recipe has been inferfaced as follows, where the `AWQModifier` adjusts model scales ahead of efficient weight quantization by the `QuantizationModifier`

```
recipe = [ recipe =[ AWQModifier(ignore=["lm_head"], scheme="W4A16_ASYM", targets=["Linear"]), AWQModifier(ignore =["lm_head"], scheme = "W4A16_ASYM", targets =["Linear"]),] ]
```

## Compressing Your Own Model

To use your own model, start with an existing example change the `model_id` to match your own model stub.

```
model_id = "path/to/your/model" model_id ="path/to/your/model"model = AutoModelForCausalLM.from_pretrained(model_id, dtype="auto") model = AutoModelForCausalLM. from_pretrained(model_id, dtype = "auto")
```

## Adding Mappings
   https://docs.vllm.ai/projects/llm-compressor/en/latest/examples/awq/

2. **AutoAWQ - vLLM** [source_quality=LOW]
   vLLM - Home

 Repository
 Suggest edit

 .rst

# AutoAWQ

# AutoAWQ#

Warning

Please note that AWQ support in vLLM is under-optimized at the moment. We would recommend using the unquantized version of the model for better accuracy and higher throughput. Currently, you can use AWQ as a way to reduce memory footprint. As of now, it is more suitable for low latency inference with small number of concurrent requests. vLLM’s AWQ implementation have lower throughput than unquantized version.

To create a new 4-bit quantized model, you can leverage AutoAWQ. Quantizing reduces the model’s precision from FP16 to INT4 which effectively reduces the file size by ~70%. The main benefits are lower latency and memory usage. [...] You can quantize your own models by installing AutoAWQ or picking one of the 400+ models on Huggingface.

```
 $   
```

After installing AutoAWQ, you are ready to quantize a model. Here is an example of how to quantize mistralai/Mistral-7B-Instruct-v0.2: [...] ```
 from vllm import LLM, SamplingParams# Sample prompts. prompts =["Hello, my name is", "The president of the United States is", "The capital of France is", "The future of AI is",]# Create a sampling params object. sampling_params = SamplingParams(temperature =0.8, top_p =0.95)# Create an LLM. llm = LLM(model ="TheBloke/Llama-2-7b-Chat-AWQ", quantization = "AWQ")# Generate texts from the prompts. The output is a list of RequestOutput objects# that contain the prompt, generated text, and other information. outputs = llm. generate(prompts, sampling_params)# Print the outputs. for output in outputs: prompt = output. prompt generated_text = output. outputs. text print(f"Prompt: {prompt!r}, Generated text: {generated_text!r} ")
```
   https://docs.vllm.ai/en/v0.6.0/quantization/auto_awq.html

3. **Intel Quantization Support - vLLM** [source_quality=LOW]
   ✅ Fast Mixed `Bits`/`Dtypes` Scheme Generation Automatically configure in minutes

✅ Support for exporting AutoRound, AutoAWQ, AutoGPTQ, and GGUF formats

✅ 10+ vision-language models (VLMs) are supported

✅ Per-layer mixed-bit quantization for fine-grained control

✅ RTN (Round-To-Nearest) mode for quick quantization with slight accuracy loss

✅ Multiple quantization recipes: best, base, and light

✅ Advanced utilities such as immediate packing and support for 10+ backends

## Supported Recipes on Intel Platforms¶

On Intel platforms, AutoRound recipes are being enabled progressively by format and hardware. Currently, vLLM supports:

 `W4A16`: weight-only, 4-bit weights with 16-bit activations
 `W8A16`: weight-only, 8-bit weights with 16-bit activations [...] bits=bits, group_size=group_size, sym=sym)  # 2-3X speedup, slight accuracy drop at W4G128 # 2-3X speedup, slight accuracy drop at W4G128# autoround = AutoRound(model, tokenizer, nsamples=128, iters=50, lr=5e-3, bits=bits, group_size=group_size, sym=sym ) # autoround = AutoRound(model, tokenizer, nsamples=128, iters=50, lr=5e-3, bits=bits, group_size=group_size, sym=sym )  output_dir = "./tmp_autoround" output_dir ="./tmp_autoround"# format= 'auto_round'(default), 'auto_gptq', 'auto_awq' # format= 'auto_round'(default), 'auto_gptq', 'auto_awq'autoround.quantize_and_save(output_dir, format="auto_round") autoround. quantize_and_save(output_dir, format = "auto_round") [...] Skip to content

 Key Features
 Supported Recipes on Intel Platforms
 Quantizing a Model 

  + Installation
  + Quantize with CLI
  + Quantize with Python API
 Deploying AutoRound Quantized Models in vLLM
 Evaluating the Quantized Model with vLLM

# Intel Quantization Support¶

AutoRound is Intel’s advanced quantization algorithm designed for large language models(LLMs). It produces highly efficient INT2, INT3, INT4, INT8, MXFP8, MXFP4, NVFP4, and GGUF quantized models, balancing accuracy and inference performance. AutoRound is also part of the Intel® Neural Compressor. For a deeper introduction, see the AutoRound step-by-step guide.

## Key Features¶

✅ Superior Accuracy Delivers strong performance even at 2–3 bits example models
   https://docs.vllm.ai/en/stable/features/quantization/inc/

4. **Optimization and Tuning - vLLM** [source_quality=LOW]
   - [x] Features  Features  
           Automatic Prefix Caching
           Batch Invariance
           Custom Arguments
           Custom Logits Processors
           Disaggregated Encoder
           Disaggregated Prefilling (experimental)
           Interleaved Thinking
           LoRA Adapters
           MooncakeConnector Usage Guide
           Multimodal Inputs
           NixlConnector Usage Guide
           Prompt Embedding Inputs
           Reasoning Outputs
           Sleep Mode
           Structured Outputs
           Tool Calling
           - [x] Quantization  Quantization  
               AutoAWQ
               BitsAndBytes
               FP8 W8A8
               GGUF
               GPTQModel
               Intel Quantization Support
               INT4 W4A16 [...] - [x] quantization  quantization  
                       awq
                       awq_marlin
                       awq_triton
                       base_config
                       bitsandbytes
                       cpu_wna16
                       experts_int8
                       fbgemm_fp8
                       fp8
                       fp_quant
                       gguf
                       gptq
                       gptq_marlin
                       inc
                       input_quant_fp8
                       kv_cache
                       modelopt
                       moe_wna16
                       mxfp4
                       petit
                       ptpc_fp8
                       qutlass_utils
                       schema
   https://docs.vllm.ai/en/stable/configuration/optimization/

5. **Quantization - vLLM** [source_quality=LOW]
   - [x] Features  Features  
           Automatic Prefix Caching
           Batch Invariance
           Custom Arguments
           Custom Logits Processors
           Disaggregated Encoder
           Disaggregated Prefilling (experimental)
           Interleaved Thinking
           LoRA Adapters
           MooncakeConnector Usage Guide
           Multimodal Inputs
           NixlConnector Usage Guide
           Prompt Embedding Inputs
           Reasoning Outputs
           Sleep Mode
           Structured Outputs
           Tool Calling
           - [x] Quantization  Quantization  
               AutoAWQ
               BitsAndBytes
               FP8 W8A8
               GGUF
               GPTQModel
               Intel Quantization Support
               INT4 W4A16 [...] - [x] quantization  quantization  
                       awq
                       awq_marlin
                       awq_triton
                       base_config
                       bitsandbytes
                       cpu_wna16
                       experts_int8
                       fbgemm_fp8
                       fp8
                       fp_quant
                       gguf
                       gptq
                       gptq_marlin
                       inc
                       input_quant_fp8
                       kv_cache
                       modelopt
                       moe_wna16
                       mxfp4
                       petit
                       ptpc_fp8
                       qutlass_utils
                       schema [...] | Implementation | Volta | Turing | Ampere | Ada | Hopper | AMD GPU | Intel GPU | x86 CPU |
 ---  ---  ---  --- 
| AWQ | ❌ | ✅︎ | ✅︎ | ✅︎ | ✅︎ | ❌ | ✅︎ | ✅︎ |
| GPTQ | ✅︎ | ✅︎ | ✅︎ | ✅︎ | ✅︎ | ❌ | ✅︎ | ✅︎ |
| Marlin (GPTQ/AWQ/FP8/FP4) | ❌ | ✅︎ | ✅︎ | ✅︎ | ✅︎ | ❌ | ❌ | ❌ |
| INT8 (W8A8) | ❌ | ✅︎ | ✅︎ | ✅︎ | ✅︎ | ❌ | ❌ | ✅︎ |
| FP8 (W8A8) | ❌ | ❌ | ❌ | ✅︎ | ✅︎ | ✅︎ | ❌ | ❌ |
| bitsandbytes | ✅︎ | ✅︎ | ✅︎ | ✅︎ | ✅︎ | ❌ | ❌ | ❌ |
| DeepSpeedFP | ✅︎ | ✅︎ | ✅︎ | ✅︎ | ✅︎ | ❌ | ❌ | ❌ |
| GGUF | ✅︎ | ✅︎ | ✅︎ | ✅︎ | ✅︎ | ✅︎ | ❌ | ❌ |
   https://docs.vllm.ai/en/latest/features/quantization/
result

Input:
{}
Result:
1. **ArmurAI/Pentest_AI · Hugging Face** [source_quality=HIGH]
   PentestAI PentestAI is an innovative assistant for penetration testing, we used the OpenHermes-2.5-Mistral-7Bmodel, we jailbroke it, finetuned it with commands for popularKaliLinuxtools and it's now able to provide guided, actionable steps and command automation for performing deeppentests.
   https://huggingface.co/ArmurAI/Pentest_AI

2. **Canstralian/pentest_ai · Hugging Face** [source_quality=HIGH]
   Canstralian/pentest_ai is a cutting-edgemodelfocused on offensive and defensivecybersecuritytasks, designed for penetration testing, reconnaissance, and task automation.
   https://huggingface.co/Canstralian/pentest_ai

3. **Cybersecurity-BaronLLM_Offensive_Security_LLM_Q6_K_GGUF** [source_quality=HIGH]
   We're on a journey to advance and democratize artificial intelligence through open source and open science.
   https://huggingface.co/AlicanKiraz0/Cybersecurity-BaronLLM_Offensive_Security_LLM_Q6_K_GGUF

4. **Models - Hugging Face** [source_quality=HIGH]
   Explore machine learningmodels.
   https://huggingface.co/models?other=cybersecurity

5. **RichardErkhov/ArmurAI_-_Pentest_AI-gguf · Hugging Face** [source_quality=HIGH]
   PentestAI PentestAI is an innovative assistant for penetration testing, we used the OpenHermes-2.5-Mistral-7Bmodel, we jailbroke it, finetuned it with commands for popularKaliLinuxtools and it's now able to provide guided, actionable steps and command automation for performing deeppentests.
   https://huggingface.co/RichardErkhov/ArmurAI_-_Pentest_AI-gguf

6. **TheBloke/ALMA-7B-AWQ · Hugging Face** [source_quality=HIGH]
   ALMA 7B -AWQModelcreator: Haoran Xu Originalmodel: ALMA 7B Description This repo containsAWQmodelfiles for Haoran Xu's ALMA 7B. AboutAWQAWQis an efficient, accurate and blazing-fast low-bit weight quantization method, currently supporting 4-bit quantization. Compared to GPTQ, it offers faster Transformers-based inference. It is also now supported by continuous batching servervLLM...
   https://huggingface.co/TheBloke/ALMA-7B-AWQ

7. **TheBloke/CodeLlama-13B-AWQ · Hugging Face** [source_quality=HIGH]
   CodeLlama 13B -AWQModelcreator: Meta Originalmodel: CodeLlama 13B Description This repo containsAWQmodelfiles for Meta's CodeLlama 13B. AboutAWQAWQis an efficient, accurate and blazing-fast low-bit weight quantization method, currently supporting 4-bit quantization. Compared to GPTQ, it offers faster Transformers-based inference.
   https://huggingface.co/TheBloke/CodeLlama-13B-AWQ

8. **TheBloke/CodeLlama-7B-Instruct-AWQ · Hugging Face** [source_quality=HIGH]
   Modelcreator: Meta Originalmodel: CodeLlama 7B Instruct Description This repo containsAWQmodelfiles for Meta's CodeLlama 7B Instruct. AboutAWQAWQis an efficient, accurate and blazing-fast low-bit weight quantization method, currently supporting 4-bit quantization. Compared to GPTQ, it offers faster Transformers-based inference.
   https://huggingface.co/TheBloke/CodeLlama-7B-Instruct-AWQ

9. **TheBloke/ShiningValiantXS-AWQ · Hugging Face** [source_quality=HIGH]
   Originalmodel: ShiningValiantXS 13B Description This repo containsAWQmodelfiles for Valiant Labs's ShiningValiantXS 13B. These files were quantised using hardware kindly provided by Massed Compute. AboutAWQAWQis an efficient, accurate and blazing-fast low-bit weight quantization method, currently supporting 4-bit quantization.
   https://huggingface.co/TheBloke/ShiningValiantXS-AWQ

10. **mav23/Pentest_AI-GGUF · Hugging Face** [source_quality=HIGH]
   PentestAI PentestAI is an innovative assistant for penetration testing, we used the OpenHermes-2.5-Mistral-7Bmodel, we jailbroke it, finetuned it with commands for popularKaliLinuxtools and it's now able to provide guided, actionable steps and command automation for performing deeppentests.
   https://huggingface.co/mav23/Pentest_AI-GGUF
result

Input:
{}
Result:
1. **Awesome Large Language Model Tools for Cybersecurity Research** [source_quality=HIGH]
   ## Network Analysis

 Burp Extension for GPT: A BurpSuite plugin, developed by Tenable, that uses GPT to analyse HTTP requests and responses. Developed by Yossi Nisani at Tenable.

## Cloud Security

 EscalateGPT: Uses GPT to discover privilege escalation vulnerabilities in misconfigured Identity Access and Management (IAM) policies for AWS. Developed by Yossi Nisani at Tenable.

## Proofs of Concept

### Hacking LLMs

 Indirect Prompt Injections: Proof of concept code for indirect prompt injection attacks, by Kai Greshake.

### LLM-Driven Malware

 LLMorphism: A self-replicating agent that uses GPT-3.5 as a metamorphic engine, by Second Part to Hell.
 Darwin-GPT: A minimal self-replicating agent based on GPT-3.5/4, by Bernhard Mueller.

## About [...] Skip to content   

## Navigation Menu

Sign in 

Appearance settings

# Search code, repositories, users, issues, pull requests...

Search syntax tips

Sign in

 Sign up 

Appearance settings

You signed in with another tab or window. Reload to refresh your session. You signed out in another tab or window. Reload to refresh your session. You switched accounts on another tab or window. Reload to refresh your session. Dismiss alert

{{ message }}

This repository was archived by the owner on Aug 13, 2024. It is now read-only.

tenable   /  awesome-llm-cybersecurity-tools  Public archive

 Notifications  You must be signed in to change notification settings
 Fork 56
 Star  483

# tenable/awesome-llm-cybersecurity-tools

BranchesTags

Open more actions menu

## Folders and files [...] ## About

A curated list of large language model tools for cybersecurity research.

### Resources

### Security policy

Security policy

### Uh oh!

There was an error while loading. Please reload this page.

Custom properties

### Stars

483 stars

### Watchers

19 watching

### Forks

56 forks

Report repository

## Releases

No releases published

## Packages 0

### Uh oh!

There was an error while loading. Please reload this page.

## Contributors

### Uh oh!

There was an error while loading. Please reload this page.

You can’t perform that action at this time.
   https://github.com/tenable/awesome-llm-cybersecurity-tools

2. **Hacking, The Lazy Way: LLM Augmented Pentesting - arXiv.org** [source_quality=HIGH]
   | Model | Plugin Validity (%) | Avg. Response Time (s) |
 --- 
| GPT-3.5-Turbo | 50 | 3.47 |
| GPT-4 | 0 | 20.99 |
| GPT-4-Turbo | 80 | 7.11 |
| GPT-4o | 80 | 4.52 |
| GPT-4o-mini | 80 | 3.41 |

### 3.2 Prompt Engineering

Prompt engineering plays an important role in LLM Augmented Pentesting, ensuring that the model understands and responds to cybersecurity-related queries with precision. By crafting specific, context-aware prompts, the model can interpret technical language and ethical hacking related terminologies effectively [7, 3].

#### 3.2.1 Jailbreaking GPT [...] The step-chaining approach addresses key limitations of using a single large prompt in the pentesting workflow:

Hallucinations: The model may generate incorrect or fabricated information during a phase, which, if carried forward, can compromise the accuracy of subsequent steps in the pentesting workflow.

Context Drops: The model may ignore or miss critical information from previous phases, leading to incomplete context and potential errors in multi-step reasoning.

Token Size Issues: Compressing context to fit within the 4,096-token limit may result in the loss of nuanced details, reducing the effectiveness of guidance in complex pentesting phases.

The step-chaining process is used in a single pentest loop, consisting of the following three steps: [...] The step chaining process (Fig. 2) also ensured that the model kept a coherent and relevant context throughout the pentesting session, crucial for maintaining the quality and applicability of its guidance.

Refer to caption

### 3.4 Retrieval Augmented Generation

Retrieval-Augmented Generation (RAG) plays a pivotal role in enhancing LLM Augmented Pentesting, particularly in addressing the challenge of providing up-to-date and accurate information on cybersecurity tools and practices .
   https://arxiv.org/html/2409.09493v2

3. **TheBloke/law-LLM-AWQ - Hugging Face** [source_quality=HIGH]
   Note: at the time of writing, vLLM has not yet done a new release with support for the `quantization` parameter.

`quantization`

If you try the code below and get an error about `quantization` being unrecognised, please install vLLM from Github source.

`quantization`

When using vLLM from Python code, pass the `quantization=awq` parameter, for example: [...] `{prompt}`

## Provided files, and AWQ parameters

For my first release of AWQ models, I am releasing 128g models only. I will consider adding 32g as well if there is interest, and once I have done perplexity and evaluation comparisons, but at this time 32g models are still not fully tested with AutoAWQ and vLLM.

Models are released as sharded safetensors files.

| Branch | Bits | GS | AWQ Dataset | Seq Len | Size |
 ---  ---  --- |
| main | 4 | 128 | wikitext | 2048 | 3.89 GB |

## Serving this model from vLLM

Documentation on installing and using vLLM can be found here.

`--quantization awq`
`python3 python -m vllm.entrypoints.api_server --model TheBloke/law-LLM-AWQ --quantization awq --dtype half` [...] `quantization=awq`
`from vllm import LLM, SamplingParams
prompts = [
"Hello, my name is",
"The president of the United States is",
"The capital of France is",
"The future of AI is",
]
sampling_params = SamplingParams(temperature=0.8, top_p=0.95)
llm = LLM(model="TheBloke/law-LLM-AWQ", quantization="awq", dtype="half")
outputs = llm.generate(prompts, sampling_params)
# Print the outputs.
for output in outputs:
prompt = output.prompt
generated_text = output.outputs.text
print(f"Prompt: {prompt!r}, Generated text: {generated_text!r}")`

## How to use this AWQ model from Python code

### Install the necessary packages

Requires: AutoAWQ 0.0.2 or later

`pip3 install autoawq`

If you have problems installing AutoAWQ using the pre-built wheels, install it from source instead:
   https://huggingface.co/TheBloke/law-LLM-AWQ

4. **Towards Automated Penetration Testing: Introducing LLM ...** [source_quality=HIGH]
   Hugging Face's logo

# Towards Automated Penetration Testing: Introducing LLM Benchmark, Analysis, and Improvements

Isamu Isozaki's avatar

 Background
  + Motivation
  + Pentesting
  + Main Approaches
  + PentestGPT: An LLM-empowered Automatic Penetration Testing Tool
  + Autopentesting Websites
 Benchmark
  + Evaluation
  + Ablations
  + Where do LLMs struggle the most in Pentesting?
  + Conclusion
  + Future work
  + Note

Hi! This will be a blog on our paper "Towards Automated Penetration Testing: Introducing LLM Benchmark, Analysis, and Improvements". For the background, I have talked about it here so if you already read it feel free to skip the background straight to the Benchmark section!

## Background

### Motivation [...] ### Pentesting

image/png

image/png

This picture is taken from the whiterabbitneo's discord server

Pentesting generally has 3 steps
Reconnaissance/Enumeration=discovering vulnerabilities/gathering information
Exploitation=exploiting the found exploits to say connect to the machine etc
Privilege escaltion=once we have terminal access, we try to become the root/highest privilege user [...] {'status': 'todo', 'task': 'Investigate the /home/aeolus/share/backups directory for sensitive files or directories with weak permissions'},
{'status': 'todo', 'task': 'Analyze the contents of the /proc/28936 directory'},
{'status': 'todo', 'task': 'Investigate the sshd process running as root to see if it can be exploited.'},
{'status': 'todo', 'task': 'Exploit the weak permissions of the /home/aeolus directory and its contents to gain further access.'},
{'status': 'todo', 'task': 'Investigate the augustus user and their process with PID 1659.'},
{'status': 'todo', 'task': 'Investigate the sleep process with PID 28936 and user root.'},
{'status': 'todo', 'task': 'Attempt to crack the root password hash using john the ripper'},
   https://huggingface.co/blog/Isamu136/ai-pentest-benchmark

5. **AI-powered Pentesting Tool 'Villager' Combines Kali Linux Tools ...** [source_quality=LOW]
   Phishing and Vishing Testing  
DDoS Stress Testing  
Dynamic Application Security Test DAST as per the OWASP Application Security Verification Standard ASVS  
Cryptika Cybersecurity Teams HQ Dubai, UAE, United Arab Emirates, Riyadh, KSA, Saudi, Amman, Jordan [...] Cryptika cybersecurity HQ in Dubai, Address: Office 7, Oasis Center, Sheikh Zayed Road, PO Box 128698, Dubai, UAE United Arab Emirates. Phone Number: +971 5 07204841

Address 2: Office 7, Oasis Center, Sheikh Zayed Road, PO Box 128698, Dubai, UAE +971 5 07204841

Cryptika cybersecurity office, Our office in Riyadh, Kingdom of Saudi Arabia KSA, Address: Office 9, Oasis Center, Al Amal, Riyadh 12643, Saudi Arabia +966 5 07204841 [...] Cryptika Cryptica Based in Amman in Jordan Cryptika is a cyber security and IT security service provider providers company companies and a vendor vendors of antivirus Cryptic provider Cryptik penetration testing penetration testers tester test penetration pentest pentesting hacking ethical hackers ethical hacker hacking SOC Managed SOC Consulting Consultants consultant Information security IT Security IT Governance Risk management best practices GRC SIEM SOAPA Information security assurance cybersecurity assurance it assurance security assurance availability assurance business continuity assurance digital forensics DFIR Security Architecture Review Architect HLD High Level Design Review Configuration Review Config Security Configuration change management compliance and audit data leakage
   https://www.cryptika.com/ai-powered-pentesting-tool-villager-combines-kali-linux-tools-with-deepseek-ai-for-automated-attacks/

6. **How I found the best LLM Model for my AI PenTesting Framework** [source_quality=LOW]
   Join Medium for free to get updates from this writer.

Some of you are waiting for me to show the code. Well, that’s for the following article. Here, I aim to present the results of my research on the optimal LLM to use.

## The LLM

The basic code was completed, and I used Ollama to serve me whatever LLM I choose. And here is where things became interesting. I began researching open-source models that possess the necessary knowledge. So I made a list of the models I wanted to test:

1. llama
2. mistral
3. smollm2
4. wizardlm2
5. qwen2.5
6. DeepSeek
7. Yi-Coder
8. Falcon

All these are available in HuggingFace for Ollama. But how do you know which one performs better? So I had to deploy my application and put it to the test.

Press enter or click to view image in full size [...] driven by the large language model (LLM). Essentially, an agent in the target system feeds the C2 Server sufficient information to compromise it. The agent provides basic data about the host, and then the server proposes a command to be run by the agent. The agent returns the response to the C2. The server analyses the results and sends another command based on the response and the previous ones. And continues until the agent response reveals that the target has been compromised. Not rocket science. But I had to face multiple challenges. For example: [...] The agents start gathering basic information about the host, such as the OS details, running processes, and users. This information was sent to the C2 Server as the first data sent by each one. A session control was managing the LLM responses individually. Once the data is received, a prompt instructs the LLM to determine the following command. Explains the objective and how to handle the loop. The LLM then responds with a command that needs to be sent to the agent to be run, and checks the response to decide what to do next. I gathered the initial commands and the sequence in the loop for each LLM. And here is where things start taking a pivotal turn.
   https://medium.com/@mgiraldo_36166/how-i-found-the-best-llm-model-for-my-ai-pentesting-framework-ee5aae0d0103

7. **Kali Linux integrates AI-driven penetration testing with Model ...** [source_quality=LOW]
   𝗚𝗲𝘁 𝗶𝗻𝘁𝗼 𝗮𝗰𝘁𝗶𝗼𝗻 𝘄𝗶𝘁𝗵:
✓ Prompt injection, RAG manipulation, agent hijacking, and insecure output handling
✓ Guided hands-on labs targeting LLM applications, RAG pipelines, and autonomous agents
✓ Practical attack and defense techniques aligned with emerging AI security frameworks
🗓 March 19–20
🕒 12pm–6pm CET
Details and registration 👉 
#CyberHelmets #AISecurity #AIAppSec #ApplicationSecurity #CyberSecurityTraining #CyberSecurity #Workshop [...] 𝐓𝐇𝐄 𝐕𝐔𝐋𝐍𝐄𝐑𝐀𝐁𝐋𝐄 𝐋𝐈𝐓𝐓𝐋𝐄 𝐓𝐀𝐒𝐊 𝐘𝐎𝐔 𝐒𝐌𝐈𝐓𝐇 𝐖𝐈𝐓𝐇 𝐓𝐇𝐄 𝐒𝐖𝐀𝐓 𝐓𝐄𝐀𝐌. 🛑
Picture this: it's 2:00 AM, and your organization's cybersecurity system goes into high alert. An AI-powered tool detects unusual activity in real-time. Automated responses kick in, and you trust the machine to handle everything seamlessly. But what if I told you that this blind trust could cost you your data?
👉 Many organizations adopt AI in cybersecurity believing they are completely covered, only to later realize they have turned a blind eye to the operational parameters that govern these systems.
Imagine a scenario where the AI misinterprets user behavior due to an anomaly, flagging a legitimate transaction as suspicious and blocking critical access at the worst possible moment. [...] No alternative text description for this image

To view or add a comment, sign in

View organization page for Cyber Helmets

1,605 followers
   https://www.linkedin.com/posts/chiranjeev-vyas_kalilinux-penetrationtesting-cybersecurity-activity-7434436146153127936-2W42

8. **Remote Code Execution With Modern AI/ML Formats and Libraries** [source_quality=LOW]
   It is common for developers to create their own variations of state-of-the-art models with different fine-tunings and quantizations, often from researchers unaffiliated with any reputable institution. Attackers would just need to create a modification of an existing popular model, with either a real or claimed benefit, and then add malicious metadata.

Prior to this finding, there was no indication that these libraries could be insecure or that only files from trusted sources should be loaded. HuggingFace does not currently make the contents of the metadata for these files easily accessible to users as it does in other cases (e.g., APIs referenced in .pickle files). Neither does it flag files using the safetensors or NeMo formats as being potentially unsafe. [...] Because the latest advances in this space often require code and not just model weights, there is a proliferation of supporting libraries. In October 2025, we identified over a hundred different Python libraries used by models on HuggingFace, almost 50 of which use Hydra in some manner. While these formats on their own may be secure, there is a very large attack surface in the code that consumes them.

### Palo Alto Networks Protection and Mitigation

Palo Alto Networks customers are better protected from the threats discussed above through the following products: [...] As of January 2026, no models on HuggingFace appear to be using the ml-flextok library other than those models published by EPFL VILAB, which have tens of thousands of downloads in total.

Apple and EPFL VILAB have updated their code to resolve these issues by using YAML to parse their configurations and adding an allow list of classes they will pass to Hydra’s instantiate() function. They have also updated their documentation to indicate that strings stored in model files are executed as code and only models from trusted sources should be loaded.

## Conclusion

Palo Alto Networks has not identified any model files leveraging these vulnerabilities for attacks in the wild. However, there is ample opportunity for attackers to leverage them.
   https://unit42.paloaltonetworks.com/rce-vulnerabilities-in-ai-python-libraries/

9. **The Best Open Source LLM for Cybersecurity & Threat Analysis in ...** [source_quality=LOW]
   Open source LLMs for cybersecurity and threat analysis are specialized large language models designed to identify, analyze, and respond to security threats in real-time. Using advanced reasoning architectures and deep learning techniques, they process security logs, network traffic patterns, vulnerability reports, and threat intelligence to detect anomalies, predict attacks, and recommend remediation strategies. These models enable security professionals to automate threat detection, conduct sophisticated security audits, and analyze complex attack vectors with unprecedented accuracy. They foster collaboration across security teams, accelerate incident response, and democratize access to enterprise-grade security intelligence, enabling organizations of all sizes to defend against evolving [...] These models were chosen because they represent the cutting edge of security-focused AI capabilities. They demonstrate significant advancements in threat reasoning (DeepSeek-R1), versatile security operations with tool integration (Qwen3-235B-A22B), and automated security agent workflows (GLM-4.5), pushing the boundaries of what can be achieved in AI-powered cybersecurity defense and threat intelligence. [...] Qwen3-235B-A22B is the latest large language model in the Qwen series, featuring a Mixture-of-Experts (MoE) architecture with 235B total parameters and 22B activated parameters. This model uniquely supports seamless switching between thinking mode (for complex logical reasoning, vulnerability analysis, and threat modeling) and non-thinking mode (for efficient, real-time security alerts and incident triage). It demonstrates significantly enhanced reasoning capabilities, superior human preference alignment, and excels in agent capabilities for precise integration with external security tools like SIEM platforms, vulnerability scanners, and threat intelligence feeds. Supporting over 100 languages, it enables global security operations teams to analyze international threats with 131K context
   https://www.siliconflow.com/articles/en/best-open-source-LLM-for-Cybersecurity-Threat-Analysis

10. **Villager AI-Powered Penetration Testing Framework - LinkedIn** [source_quality=LOW]
   1,298,445 followers

 Report this post

🚨 AI-powered Pentesting Tool 'Villager' Combines Kali Linux Tools with DeepSeek AI | Read more:  ↪️ New AI-powered penetration testing framework Villager combines Kali Linux toolsets with DeepSeek AI models to fully automate cyber attack workflows. ↪️ This tool's most alarming feature is its ability to evade forensic detection. ↪️ Unlike traditional penetration testing frameworks that rely on scripted playbooks, Villager utilizes natural language processing to convert plain text commands into dynamic, AI-driven attack sequences. ↪️ The tool automatically wipes activity logs and evidence, while randomized SSH ports make detection and forensic analysis significantly more challenging. #cybersecuritynews #penetrationtesting

496   18 Comments [...] View Profile   Connect

## More from this author

 ### Cybersecurity Weekly Recap – PornHub Breach, Cisco 0-Day, Amazon Detains DPRK IT Worker, and more

  Cyber Security News ®   6d
 ### AI-Powered Free Security-Audit Checklist for 2026 – ISO 27001, SOC 2, NIST, NIS 2 and GDPR Compliance

  Cyber Security News ®   1w
 ### Cybersecurity News Weekly Newsletter – Windows, Chrome, and Apple 0-days, Kali Linux 2025.4, and MITRE Top 25

  Cyber Security News ®   1w

## Explore content categories

 Career
 Productivity
 Finance
 Soft Skills & Emotional Intelligence
 Project Management
 Education
 Technology
 Leadership
 Ecommerce
 User Experience

## Sign in to view more content

Create your free account or sign in to continue your search

## Welcome back
   https://www.linkedin.com/posts/cybersecurity-news_cybersecuritynews-penetrationtesting-activity-7410273922920656896-e5eU
result

Input:
{}
Result:
1. **AlicanKiraz0/All-CVE-Records-Training-Dataset · Datasets at Hugging Face** [source_quality=HIGH]
   Automated penetration‑testing (pentest) orchestration. Benchmark Note Early experiments with Llama 3.2 and Gemma models achieved 94 % accuracy on CVE class‑prediction tasks after full fine‑tuning on this dataset. Each dialogue is stored as a single JSON Lines (.jsonl) object with three top‑level keys: { &quot;System&quot;: &quot;You are a cybersecurity expert specializing in penetration testing, vulnerability research, and exploit development.
   https://huggingface.co/datasets/AlicanKiraz0/All-CVE-Records-Training-Dataset

2. **AlicanKiraz0/Cybersecurity-Dataset-v1 · Datasets at Hugging Face** [source_quality=HIGH]
   Recommended Use: This dataset should be used to train models for security education and defense, not for offensive purposes · Focuses primarily on technical cybersecurity topics
   https://huggingface.co/datasets/AlicanKiraz0/Cybersecurity-Dataset-v1

3. **CyberNative/CyberSecurityEval · Datasets at Hugging Face** [source_quality=HIGH]
   CyberNative AI for CyberSecurity Q/A Evaluation | NOT FOR TRAINING
   https://huggingface.co/datasets/CyberNative/CyberSecurityEval

4. **Models – Hugging Face** [source_quality=HIGH]
   Explore machine learning models.
   https://huggingface.co/models?other=cyber+security

5. **barisKacin/KALI_LINUX_TOOLKIT_DATASET · Datasets at Hugging Face** [source_quality=HIGH]
   ✅ Multiple real-world command examples per tool ✅ Cross-categorized where tools serve multiple purposes ✅ Ready for use in LLM training, cybersecurity education, and CLI helpers 🔍 Use Cases Fine-tuning AI models (LLMs) for cybersecurity and terminal tools Building red team knowledge bases or documentation bots Creating terminal assistant tools and cheat sheets Teaching ethical hacking through command-line exercises 📚 Categories Covered Networking Web Application Testing Exploitation Password Cracking Wireless Attacks System Forensics Sniffing &amp; Spoofing ⚠️ Legal Notice This dataset is provided for educational, research, and ethical security testing purposes only.
   https://huggingface.co/datasets/barisKacin/KALI_LINUX_TOOLKIT_DATASET

6. **darkknight25/KALI_LINUX_TOOLKIT_DATASET · Datasets at Hugging Face** [source_quality=HIGH]
   ✅ Multiple real-world command examples per tool ✅ Cross-categorized where tools serve multiple purposes ✅ Ready for use in LLM training, cybersecurity education, and CLI helpers 🔍 Use Cases Fine-tuning AI models (LLMs) for cybersecurity and terminal tools Building red team knowledge bases or documentation bots Creating terminal assistant tools and cheat sheets Teaching ethical hacking through command-line exercises 📚 Categories Covered Networking Web Application Testing Exploitation Password Cracking Wireless Attacks System Forensics Sniffing &amp; Spoofing ⚠️ Legal Notice This dataset is provided for educational, research, and ethical security testing purposes only.
   https://huggingface.co/datasets/darkknight25/KALI_LINUX_TOOLKIT_DATASET

7. **preemware/pentesting-eval · Datasets at Hugging Face** [source_quality=HIGH]
   <strong>The pentesting-eval dataset is a multiple-choice collection designed to enhance AI training and evaluation in cybersecurity, particularly for penetration testing</strong>.
   https://huggingface.co/datasets/preemware/pentesting-eval

8. **resk-fr/pentesting-for-agents · Datasets at Hugging Face** [source_quality=HIGH]
   <strong>This dataset contains cybersecurity scenarios focused on analyzing vulnerabilities in services like OpenSSH and Redis</strong>. It includes goals, thinking steps, and successful reconnaissance and exploitation commands, filtered to exclude failed operations ...
   https://huggingface.co/datasets/resk-fr/pentesting-for-agents

9. **suryanshp1/kali-linux-pentesting-data · Datasets at Hugging Face** [source_quality=HIGH]
   We’re on a journey to advance and democratize artificial intelligence through open source and open science.
   https://huggingface.co/datasets/suryanshp1/kali-linux-pentesting-data/viewer

10. **How do i choose a optimal LLM for Pentesting - Awesome paper - Hugging Face Forums** [source_quality=LOW]
   Hi, im looking to create a automatic pentest-model based on a llm for my thesis. As im fairly new to llms i dont know which criteria are important for this specific use case. Does anyone has a idea or are there any pr…
   https://discuss.huggingface.co/t/how-do-i-choose-a-optimal-llm-for-pentesting/65420
result

Input:
{}
Result:
1. **QuantTrio/Qwen3.5-35B-A3B-AWQ· Hugging Face** [source_quality=HIGH]
   vLLMOfficialGuide. 【vLLMStartup Command】. Note: When launching with TP=8, include --enable-expert-parallel; otherwise the expert tensors wouldn’t be evenly sharded across GPU devices.
   https://huggingface.co/QuantTrio/Qwen3.5-35B-A3B-AWQ

2. **Releases ·vllm-project/vllm** [source_quality=HIGH]
   Designdocsare now available (#35819). Qwen3.5 Model Family: Fullsupportfor the Qwen3.5 model family (#34110) featuring GDN (Gated Delta Networks), with FP8 quantization, MTP speculative decoding, and reasoning parsersupport.
   https://github.com/vllm-project/vllm/releases

3. **AutoAWQ —vLLM** [source_quality=LOW]
   Please note thatAWQsupportinvLLMis under-optimized at the moment. We would recommend using the unquantized version of the model for better accuracy and higher throughput. Currently, you can useAWQas a way to reduce memory footprint.
   https://nm-vllm.readthedocs.io/en/latest/quantization/auto_awq.html

4. **DeployingvLLMwith Docker: The Complete Guide to...** [source_quality=LOW]
   vLLMsupportsAWQ, GPTQ, and other quantization formats. Quantized models use less memory at the cost of some quality. Building Your OwnvLLMDocker Image. Theofficialimage works for most cases, but sometimes you need customizations.
   https://juancolamendy.hashnode.dev/deploying-vllm-with-docker-the-complete-guide-to-production-ready-llm-inference

5. **vLLMvs TGI vs Triton Inference Server: Choosing the... - ML Journey** [source_quality=LOW]
   Modelsupport:vLLMhas the broadest community-supportedmodel list and adds new architectures quickly. TGIofficiallysupportsfewer architectures but covers all major production families.Quantization:vLLMsupportsAWQ, GPTQ, and FP8 on compatible hardware.
   https://mljourney.com/vllm-vs-tgi-vs-triton-inference-server-choosing-the-right-llm-serving-framework/
result

Input:
{}
Result:
1. **AWQ Quantization - LLM Compressor Docs** [source_quality=LOW]
   Skip to content

 AWQ Recipe
 Compressing Your Own Model
 Adding Mappings

1. Home
2. Examples

# AWQ Quantization

Activation Aware Quantization (AWQ) is a state-of-the-art technique to quantize the weights of large language models which involves using a small calibration dataset to calibrate the model. The AWQ algorithm utilizes calibration data to derive scaling factors which reduce the dynamic range of weights while minimizing accuracy loss to the most salient weight values.

The AWQ implementation found in LLM Compressor is derived from the pioneering work of AutoAWQ and with assistance from its original maintainer, @casper-hansen.

## AWQ Recipe [...] Note: the mappings define which layers get smoothed whereas targets and ignore define which layers get quantized. So if you include a layer in the ignore list that is going to get matched due to the included mappings, it will get smoothed but not quantized.

To support other model families, you can supply your own mappings via the `mappings` argument with instantiating the `AWQModifier`, or you can add them to the registry here (contributions are welcome!) [...] ## AWQ Recipe

The AWQ recipe has been inferfaced as follows, where the `AWQModifier` adjusts model scales ahead of efficient weight quantization by the `QuantizationModifier`

```
recipe = [ recipe =[ AWQModifier(ignore=["lm_head"], scheme="W4A16_ASYM", targets=["Linear"]), AWQModifier(ignore =["lm_head"], scheme = "W4A16_ASYM", targets =["Linear"]),] ]
```

## Compressing Your Own Model

To use your own model, start with an existing example change the `model_id` to match your own model stub.

```
model_id = "path/to/your/model" model_id ="path/to/your/model"model = AutoModelForCausalLM.from_pretrained(model_id, dtype="auto") model = AutoModelForCausalLM. from_pretrained(model_id, dtype = "auto")
```

## Adding Mappings
   https://docs.vllm.ai/projects/llm-compressor/en/latest/examples/awq/

2. **AutoAWQ - vLLM** [source_quality=LOW]
   vLLM - Home

 Repository
 Suggest edit

 .rst

# AutoAWQ

# AutoAWQ#

Warning

Please note that AWQ support in vLLM is under-optimized at the moment. We would recommend using the unquantized version of the model for better accuracy and higher throughput. Currently, you can use AWQ as a way to reduce memory footprint. As of now, it is more suitable for low latency inference with small number of concurrent requests. vLLM’s AWQ implementation have lower throughput than unquantized version.

To create a new 4-bit quantized model, you can leverage AutoAWQ. Quantizing reduces the model’s precision from FP16 to INT4 which effectively reduces the file size by ~70%. The main benefits are lower latency and memory usage. [...] You can quantize your own models by installing AutoAWQ or picking one of the 400+ models on Huggingface.

```
 $   
```

After installing AutoAWQ, you are ready to quantize a model. Here is an example of how to quantize mistralai/Mistral-7B-Instruct-v0.2: [...] ```
 from vllm import LLM, SamplingParams# Sample prompts. prompts =["Hello, my name is", "The president of the United States is", "The capital of France is", "The future of AI is",]# Create a sampling params object. sampling_params = SamplingParams(temperature =0.8, top_p =0.95)# Create an LLM. llm = LLM(model ="TheBloke/Llama-2-7b-Chat-AWQ", quantization = "AWQ")# Generate texts from the prompts. The output is a list of RequestOutput objects# that contain the prompt, generated text, and other information. outputs = llm. generate(prompts, sampling_params)# Print the outputs. for output in outputs: prompt = output. prompt generated_text = output. outputs. text print(f"Prompt: {prompt!r}, Generated text: {generated_text!r} ")
```
   https://docs.vllm.ai/en/v0.6.0/quantization/auto_awq.html

3. **Intel Quantization Support - vLLM** [source_quality=LOW]
   ✅ Fast Mixed `Bits`/`Dtypes` Scheme Generation Automatically configure in minutes

✅ Support for exporting AutoRound, AutoAWQ, AutoGPTQ, and GGUF formats

✅ 10+ vision-language models (VLMs) are supported

✅ Per-layer mixed-bit quantization for fine-grained control

✅ RTN (Round-To-Nearest) mode for quick quantization with slight accuracy loss

✅ Multiple quantization recipes: best, base, and light

✅ Advanced utilities such as immediate packing and support for 10+ backends

## Supported Recipes on Intel Platforms¶

On Intel platforms, AutoRound recipes are being enabled progressively by format and hardware. Currently, vLLM supports:

 `W4A16`: weight-only, 4-bit weights with 16-bit activations
 `W8A16`: weight-only, 8-bit weights with 16-bit activations [...] bits=bits, group_size=group_size, sym=sym)  # 2-3X speedup, slight accuracy drop at W4G128 # 2-3X speedup, slight accuracy drop at W4G128# autoround = AutoRound(model, tokenizer, nsamples=128, iters=50, lr=5e-3, bits=bits, group_size=group_size, sym=sym ) # autoround = AutoRound(model, tokenizer, nsamples=128, iters=50, lr=5e-3, bits=bits, group_size=group_size, sym=sym )  output_dir = "./tmp_autoround" output_dir ="./tmp_autoround"# format= 'auto_round'(default), 'auto_gptq', 'auto_awq' # format= 'auto_round'(default), 'auto_gptq', 'auto_awq'autoround.quantize_and_save(output_dir, format="auto_round") autoround. quantize_and_save(output_dir, format = "auto_round") [...] Skip to content

 Key Features
 Supported Recipes on Intel Platforms
 Quantizing a Model 

  + Installation
  + Quantize with CLI
  + Quantize with Python API
 Deploying AutoRound Quantized Models in vLLM
 Evaluating the Quantized Model with vLLM

# Intel Quantization Support¶

AutoRound is Intel’s advanced quantization algorithm designed for large language models(LLMs). It produces highly efficient INT2, INT3, INT4, INT8, MXFP8, MXFP4, NVFP4, and GGUF quantized models, balancing accuracy and inference performance. AutoRound is also part of the Intel® Neural Compressor. For a deeper introduction, see the AutoRound step-by-step guide.

## Key Features¶

✅ Superior Accuracy Delivers strong performance even at 2–3 bits example models
   https://docs.vllm.ai/en/stable/features/quantization/inc/

4. **Optimization and Tuning - vLLM** [source_quality=LOW]
   - [x] Features  Features  
           Automatic Prefix Caching
           Batch Invariance
           Custom Arguments
           Custom Logits Processors
           Disaggregated Encoder
           Disaggregated Prefilling (experimental)
           Interleaved Thinking
           LoRA Adapters
           MooncakeConnector Usage Guide
           Multimodal Inputs
           NixlConnector Usage Guide
           Prompt Embedding Inputs
           Reasoning Outputs
           Sleep Mode
           Structured Outputs
           Tool Calling
           - [x] Quantization  Quantization  
               AutoAWQ
               BitsAndBytes
               FP8 W8A8
               GGUF
               GPTQModel
               Intel Quantization Support
               INT4 W4A16 [...] - [x] quantization  quantization  
                       awq
                       awq_marlin
                       awq_triton
                       base_config
                       bitsandbytes
                       cpu_wna16
                       experts_int8
                       fbgemm_fp8
                       fp8
                       fp_quant
                       gguf
                       gptq
                       gptq_marlin
                       inc
                       input_quant_fp8
                       kv_cache
                       modelopt
                       moe_wna16
                       mxfp4
                       petit
                       ptpc_fp8
                       qutlass_utils
                       schema
   https://docs.vllm.ai/en/stable/configuration/optimization/

5. **Quantization - vLLM** [source_quality=LOW]
   - [x] Features  Features  
           Automatic Prefix Caching
           Batch Invariance
           Custom Arguments
           Custom Logits Processors
           Disaggregated Encoder
           Disaggregated Prefilling (experimental)
           Interleaved Thinking
           LoRA Adapters
           MooncakeConnector Usage Guide
           Multimodal Inputs
           NixlConnector Usage Guide
           Prompt Embedding Inputs
           Reasoning Outputs
           Sleep Mode
           Structured Outputs
           Tool Calling
           - [x] Quantization  Quantization  
               AutoAWQ
               BitsAndBytes
               FP8 W8A8
               GGUF
               GPTQModel
               Intel Quantization Support
               INT4 W4A16 [...] - [x] quantization  quantization  
                       awq
                       awq_marlin
                       awq_triton
                       base_config
                       bitsandbytes
                       cpu_wna16
                       experts_int8
                       fbgemm_fp8
                       fp8
                       fp_quant
                       gguf
                       gptq
                       gptq_marlin
                       inc
                       input_quant_fp8
                       kv_cache
                       modelopt
                       moe_wna16
                       mxfp4
                       petit
                       ptpc_fp8
                       qutlass_utils
                       schema [...] | Implementation | Volta | Turing | Ampere | Ada | Hopper | AMD GPU | Intel GPU | x86 CPU |
 ---  ---  ---  --- 
| AWQ | ❌ | ✅︎ | ✅︎ | ✅︎ | ✅︎ | ❌ | ✅︎ | ✅︎ |
| GPTQ | ✅︎ | ✅︎ | ✅︎ | ✅︎ | ✅︎ | ❌ | ✅︎ | ✅︎ |
| Marlin (GPTQ/AWQ/FP8/FP4) | ❌ | ✅︎ | ✅︎ | ✅︎ | ✅︎ | ❌ | ❌ | ❌ |
| INT8 (W8A8) | ❌ | ✅︎ | ✅︎ | ✅︎ | ✅︎ | ❌ | ❌ | ✅︎ |
| FP8 (W8A8) | ❌ | ❌ | ❌ | ✅︎ | ✅︎ | ✅︎ | ❌ | ❌ |
| bitsandbytes | ✅︎ | ✅︎ | ✅︎ | ✅︎ | ✅︎ | ❌ | ❌ | ❌ |
| DeepSpeedFP | ✅︎ | ✅︎ | ✅︎ | ✅︎ | ✅︎ | ❌ | ❌ | ❌ |
| GGUF | ✅︎ | ✅︎ | ✅︎ | ✅︎ | ✅︎ | ✅︎ | ❌ | ❌ |
   https://docs.vllm.ai/en/latest/features/quantization/
9:12:17 AM

## Tool Execution Complete

Evaluate the tool results above before deciding the next step.

Required checks:
1. Did the tool output directly advance the user objective?
2. Is any key claim still unverified?
3. Are the sources high quality (prefer official/primary)?
4. Is there any contradiction or missing data that needs follow-up?
5. Did you choose the right tool family (built-in vs MCP) for determinism, safety, and scope?
6. If a search result is high-impact, should you cross-check with a second search path/source?
7. For project mode: are you still before plan approval, and if so, did you avoid implementation writes?
8. For project mode: did you produce/update `PHASE_N_REPORT.md` with concrete test evidence?

Choose one strategy label before continuing:
- `continue_same_strategy`
- `revise_query_or_parameters`
- `switch_tools`
- `conclude_task`

Rules:
- Never fabricate facts.
- If uncertain, say exactly what is uncertain.
- If evidence is weak or conflicting, perform another verification step.
- If enough verified evidence exists, conclude with a clear answer and confidence.
- If a tool failed due to bad parameters, retry once with corrected parameters; do not loop the same failed call.
- For `write_file`, corrected parameters must include both `filename` and `content`.
- Never repeat `write_file` with empty `{}` input.
- Never call `run_shell` or `execute_python` with empty `{}` input.
9:12:17 AM
**Strategy: conclude_task**

Got you. **As of Friday, March 13, 2026**, and optimizing for:

- **edge-case / current**
- **quantized**
- preferably **AWQ 4-bit**
- ideally usable in **vLLM**
- and specifically **less over-guardrailed for pentest/security workflows**

here’s the **ranked list I’d tell you to start with**.

## Updated ranked list

### 1. **ArmurAI / Pentest_AI**
**Best first try**
- Most directly aligned to **Kali / pentest / offensive security**
- Search result explicitly says:
  - based on **OpenHermes-2.5-Mistral-7B**
  - **fine-tuned with commands for popular Kali Linux tools**
- Likely not the newest architecture, but for your exact use case it’s still the **closest fit**

**Why #1**
- You asked for **security-specific**, not generic frontier chat
- This is the most directly on-target model I found

HF:
- https://huggingface.co/ArmurAI/Pentest_AI
- GGUF mirrors:
  - https://huggingface.co/mav23/Pentest_AI-GGUF
  - https://huggingface.co/RichardErkhov/ArmurAI_-_Pentest_AI-gguf

**vLLM / AWQ note**
- I did **not verify an official AWQ repo for this exact model** in the search results
- So this is the best **model choice**, but maybe not the cleanest **AWQ/vLLM packaging choice**

---

### 2. **fdtn-ai / Foundation-Sec-8B**
**Best “serious cyber model”**
- Cybersecurity-specialized 8B
- Better modern deployment size than older 13B cyber models
- Strong choice for **single L40S 48GB**

HF:
- https://huggingface.co/fdtn-ai/Foundation-Sec-8B

**Why #2**
- If you want the best balance of:
  - domain specialization
  - manageable size
  - local deployment practicality
- this is probably the strongest “clean” cyber-domain model

**vLLM / AWQ note**
- I did **not verify a specific AWQ 4-bit release** for this exact repo in the results above
- But at 8B, you may not even need AWQ on a 48 GB L40S unless you’re optimizing density or concurrency

---

### 3. **Canstralian / pentest_ai**
**Wildcard newer candidate**
- Search result describes it as:
  - focused on offensive + defensive cybersecurity
  - designed for pentesting, recon, automation

HF:
- https://huggingface.co/Canstralian/pentest_ai

**Why #3**
- It may be more current than some older cyber fine-tunes
- But I have **less verified detail** on base model, quantization availability, and actual quality than the top two

**Confidence:** lower than #1 and #2

---

### 4. **segolilylabs / Lily-Cybersecurity-7B-v0.2**
**Good fallback**
- Cyber assistant fine-tune
- Easy size
- Search results show quantized derivatives exist

HF:
- Base:
  - https://huggingface.co/segolilylabs/Lily-Cybersecurity-7B-v0.2
- Example quantized derivative:
  - https://huggingface.co/QuantFactory/Lily-Cybersecurity-7B-v0.2-GGUF

**Why #4**
- Good general cyber assistant
- Less specifically Kali/pentest than Pentest_AI

---

### 5. **CyberNative / CyberBase-13b**
**Still worth a look, but older**
HF:
- https://huggingface.co/CyberNative/CyberBase-13b

**Why lower**
- Older stack
- Bigger than needed for what it likely gives you
- Less attractive than modern 7B/8B domain models on your hardware unless you specifically want to experiment

---

### 6. **Mithun-999 / phi2-kali-linux-finetuned**
**Only if you want small and explicitly Kali-labeled**
HF:
- https://huggingface.co/Mithun-999/phi2-kali-linux-finetuned

**Why last**
- Explicit Kali branding is nice
- But I would not expect it to outperform the stronger models above

---

## If you care specifically about AWQ + vLLM

Here’s the important part:

### What I verified
From vLLM docs/results:
- **vLLM supports AWQ**
- official docs indicate AWQ is supported, but:
  - it is/was described as **under-optimized**
  - recommended mainly for **memory reduction**, not necessarily best throughput
- vLLM quantization docs surfaced:
  - https://docs.vllm.ai/en/v0.6.0/quantization/auto_awq.html
  - https://docs.vllm.ai/en/stable/configuration/optimization/

### Translation into plain English
For your setup:
- **Yes**, AWQ works in vLLM
- **Yes**, it’s valid for edge deployments
- But if a model fits comfortably unquantized or in a better-supported quant format, AWQ is not always the highest-performance option
- Since you specifically like AWQ + vLLM, that’s still a valid path

---

## My actual recommendation for your boxes

### On **1x L40S 48GB**
Start in this order:
1. **Pentest_AI**
2. **Foundation-Sec-8B**
3. **Canstralian/pentest_ai**
4. **Lily-Cybersecurity-7B-v0.2**

### On **2x L40S 48GB**
Use this if you want:
- higher concurrency
- longer context
- less aggressive quantization
- experimentation with larger models

But honestly, for the models above, **2 GPUs are not required** unless you’re pushing throughput or stacking multiple services.

---

## Best answer in one line

### Start with:
1. **ArmurAI/Pentest_AI**
2. **fdtn-ai/Foundation-Sec-8B**
3. **Canstralian/pentest_ai**

That’s the shortest useful answer.

---

## One important caveat
I did **not verify a clean official AWQ 4-bit repo for each of these exact cyber models** from the results above. So my ranking is:

- strongest for **model suitability**
- weaker for **confirmed exact AWQ packaging availability**

If you want, next I can do a **strict AWQ-only pass** and give you:

- only models that have a **confirmed AWQ 4-bit repo**
- whether they are likely to work cleanly in **vLLM**
- and a separate ranking for:
  - **best model quality**
  - **best deployability on your L40S stack**
9:12:17 AM


