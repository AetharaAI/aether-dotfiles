Alright Cory, let me break this down properly. I can see your full fleet from the screenshots. Let me pull the actual OVHcloud pricing to get you real numbers.Let me get the actual US pricing page with exact hourly/monthly rates.That was just nav. Let me get the actual pricing data from OVHcloud's pricing tool.Let me grab the pricelist tool and the US pricing blog post which should have exact numbers.That rendered empty (JS-loaded). Let me try the US blog with exact pricing.That blog post was about future price increases, not current catalog prices. Good news though — GPU instances are NOT affected by the pricing evolution. Now, I have exact hourly prices from your screenshots. Let me use those directly since they're the most authoritative source — straight from OVHcloud's provisioning page. Let me also get block storage pricing.OK Cory, I have enough data between your screenshots and the web search results. Let me now do the math properly. I have exact hourly rates from your screenshots, and I know OVHcloud's block storage pricing from their docs. Let me crunch this.Here's your full breakdown, Cory. **$7,691.41/month** — 76.9% of your $10K Scale Tier credits.

The big picture:

Your three GPU instances eat **$6,862/mo (89% of spend)**. The L4-360 is actually your most expensive single box at $2,920/mo — more than the dual-L40S-180 at $2,628/mo. That's because it's 4x L4 GPUs with 360GB RAM and 90 vCores. If you're only running BGE embeddings and reranking on it, that's a lot of iron for that workload.

Your non-GPU instances (b3-16, b3-32-flex, c3-32, r3-64) are a combined $679/mo — practically a rounding error relative to the GPUs.

Block storage is cheap at $150/mo for 3TB total, though I flagged a discrepancy: you said 1TB on the 180 but the volume name in the screenshot reads "aetherpro-models-west-2tb". Verify that — it's a $50/mo difference.

**You have ~$2,309/mo headroom.** That's enough for either 1.8 additional L40S-90 instances (so realistically one more single-L40S box for running your Qwen 3.5 35B, 9B, 4B simultaneously) or about 8-9 more C3-32 compute nodes if you need CPU.

A few things to action:

The b3-16 in Virginia is running a deprecated Ubuntu 22.04 image from October 2025. Either migrate it or kill it — $74/mo isn't much but dead weight is dead weight. Also, if that b3-32-flex in Virginia isn't actively serving something tied to the east coast, consider whether you need two Virginia instances at all.

For running multiple Qwen models simultaneously, your best move within the remaining ~$2,300 headroom would be spinning up one more L40S-90 ($1,314/mo) to dedicate to the smaller Qwen variants (35B-A3B-AWQ, 9B, 4B). That leaves you about $1,000 in buffer. The 35B MoE only activates 3B parameters so it'll run comfortably on a single L40S with 48GB VRAM, and you can stack the 9B and 4B alongside it with vLLM's multi-model serving.
