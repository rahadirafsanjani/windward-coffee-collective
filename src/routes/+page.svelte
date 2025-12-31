<script lang="ts">
    import Header from "$lib/components/Header.svelte";
    import Footer from "$lib/components/Footer.svelte";
    import ProductCard from "$lib/components/ProductCard.svelte";
    import TestimonialCard from "$lib/components/TestimonialCard.svelte";
    import * as Accordion from "$lib/components/ui/accordion";
    import { Motion } from "svelte-motion";
    import data from "$lib/data.json" with { type: "json" };

    const bestProducts = data.products
        .filter((p) => p.isBestSeller)
        .slice(0, 8);
    const testimonials = data.testimonials.slice(0, 6);
</script>

<Header />

<main class="flex-1">
    <!-- Hero Section -->
    <section
        class="relative flex items-center justify-center min-h-[100vh] bg-background"
    >
        <div class="container max-w-4xl mx-auto text-center px-6 py-20">
            <Motion
                initial={{ opacity: 0, y: 40 }}
                animate={{ opacity: 1, y: 0 }}
                transition={{ duration: 0.8, ease: "easeOut" }}
            >
                <h1 class="font-semibold mb-6 text-4xl md:text-5xl lg:text-6xl">
                    Specialty Coffee<br />Roasted with Care
                </h1>
            </Motion>

            <Motion
                initial={{ opacity: 0, y: 30 }}
                animate={{ opacity: 1, y: 0 }}
                transition={{ duration: 0.8, delay: 0.2, ease: "easeOut" }}
            >
                <p
                    class="text-lg md:text-xl text-muted-foreground max-w-2xl mx-auto mb-10"
                >
                    We work directly with farmers to ensure quality,
                    transparency, and sustainability—creating exceptional coffee
                    experiences from farmer to guest.
                </p>
            </Motion>

            <Motion
                initial={{ opacity: 0, y: 20 }}
                animate={{ opacity: 1, y: 0 }}
                transition={{ duration: 0.6, delay: 0.4, ease: "easeOut" }}
            >
                <div class="flex gap-4 justify-center flex-wrap">
                    <a href="/products" class="btn-primary inline-block"
                        >Shop Coffee</a
                    >
                    <a href="#about" class="btn-secondary inline-block"
                        >Our Story</a
                    >
                </div>
            </Motion>
        </div>
    </section>

    <!-- Best Products Section -->
    <section class="section bg-muted/30">
        <div class="container max-w-7xl mx-auto px-6">
            <Motion
                initial={{ opacity: 0, y: 30 }}
                animate={{ opacity: 1, y: 0 }}
                transition={{ duration: 0.6, delay: 0.2 }}
            >
                <div class="mb-16 text-center">
                    <h2 class="font-semibold mb-4">Selected Coffees</h2>
                    <p class="text-muted-foreground max-w-2xl mx-auto">
                        Handpicked varieties from our direct trade partnerships
                    </p>
                </div>
            </Motion>

            <div class="grid gap-8 sm:grid-cols-2 lg:grid-cols-4">
                {#each bestProducts as product, i (product.id)}
                    <Motion
                        initial={{ opacity: 0, y: 30 }}
                        animate={{ opacity: 1, y: 0 }}
                        transition={{
                            duration: 0.5,
                            delay: 0.4 + i * 0.08,
                            ease: "easeOut",
                        }}
                    >
                        <ProductCard {product} />
                    </Motion>
                {/each}
            </div>

            <Motion
                initial={{ opacity: 0, y: 20 }}
                animate={{ opacity: 1, y: 0 }}
                transition={{ duration: 0.5, delay: 1.2 }}
            >
                <div class="text-center mt-12">
                    <a href="/products" class="btn-secondary inline-block"
                        >Shop All Coffee</a
                    >
                </div>
            </Motion>
        </div>
    </section>

    <!-- About/Sustainability Section -->
    <section id="about" class="section bg-background">
        <div class="container max-w-5xl mx-auto px-6">
            <div class="grid md:grid-cols-2 gap-12 items-center">
                <Motion
                    initial={{ opacity: 0, x: -50 }}
                    animate={{ opacity: 1, x: 0 }}
                    transition={{ duration: 0.8, delay: 1.4, ease: "easeOut" }}
                >
                    <div>
                        <h2 class="font-semibold mb-6">
                            Founded on Social Sustainability
                        </h2>
                        <p
                            class="text-muted-foreground text-lg leading-relaxed mb-6"
                        >
                            In our opinion, sustainability in coffee starts with
                            financial sustainability for the farmers. To make a
                            difference, we believe that we have to start with
                            ourselves by creating coffee experiences that
                            contribute to this development.
                        </p>
                        <p
                            class="text-muted-foreground text-lg leading-relaxed mb-8"
                        >
                            We work directly with coffee farmers to ensure fair
                            compensation, quality beans, and transparent trade
                            practices that benefit everyone in the supply chain.
                        </p>
                        <a
                            href="mailto:hello@coffeecollective.com"
                            class="btn-primary inline-block"
                        >
                            Get in Touch
                        </a>
                    </div>
                </Motion>

                <Motion
                    initial={{ opacity: 0, x: 50 }}
                    animate={{ opacity: 1, x: 0 }}
                    transition={{ duration: 0.8, delay: 1.6, ease: "easeOut" }}
                >
                    <div class="bg-muted/50 aspect-square rounded-sm">
                        <!-- Placeholder for image - you can add your own -->
                        <div
                            class="w-full h-full flex items-center justify-center text-muted-foreground"
                        >
                            [Sustainability Image]
                        </div>
                    </div>
                </Motion>
            </div>
        </div>
    </section>

    <!-- Testimonials Section -->
    <section class="section bg-muted/30">
        <div class="container max-w-7xl mx-auto px-6">
            <div class="mb-16 text-center">
                <h2 class="font-semibold mb-4">Customer Experiences</h2>
                <p class="text-muted-foreground max-w-2xl mx-auto">
                    What coffee lovers are saying about our direct trade beans
                </p>
            </div>
            <div class="grid gap-8 sm:grid-cols-2 lg:grid-cols-3">
                {#each testimonials as testimonial (testimonial.id)}
                    <TestimonialCard {testimonial} />
                {/each}
            </div>
        </div>
    </section>

    <!-- FAQ Section -->
    <section class="section bg-background">
        <div class="container max-w-3xl mx-auto px-6">
            <div class="mb-12 text-center">
                <h2 class="font-semibold mb-4">Common Questions</h2>
            </div>
            <Accordion.Root type="single" class="w-full">
                <Accordion.Item value="item-1">
                    <Accordion.Trigger
                        >How is your coffee sourced?</Accordion.Trigger
                    >
                    <Accordion.Content>
                        We partner directly with sustainable coffee farms around
                        the world, ensuring fair trade practices and the highest
                        quality beans. Each batch is carefully selected and
                        roasted to perfection in small batches.
                    </Accordion.Content>
                </Accordion.Item>
                <Accordion.Item value="item-2">
                    <Accordion.Trigger
                        >What's your shipping policy?</Accordion.Trigger
                    >
                    <Accordion.Content>
                        We offer free shipping on all orders over $50. Standard
                        shipping takes 3-5 business days, and we also offer
                        expedited shipping options at checkout. All orders are
                        shipped fresh within 24 hours of roasting.
                    </Accordion.Content>
                </Accordion.Item>
                <Accordion.Item value="item-3">
                    <Accordion.Trigger
                        >How should I store my coffee?</Accordion.Trigger
                    >
                    <Accordion.Content>
                        Store your coffee in an airtight container in a cool,
                        dark place. Avoid moisture, heat, and light to preserve
                        freshness. We recommend grinding beans just before
                        brewing for the best flavor experience.
                    </Accordion.Content>
                </Accordion.Item>
                <Accordion.Item value="item-4">
                    <Accordion.Trigger
                        >Do you offer subscriptions?</Accordion.Trigger
                    >
                    <Accordion.Content>
                        Yes! We offer flexible subscription plans where you can
                        receive your favorite coffee delivered regularly. You
                        can pause, skip, or cancel anytime. Subscribers also get
                        10% off all orders.
                    </Accordion.Content>
                </Accordion.Item>
                <Accordion.Item value="item-5">
                    <Accordion.Trigger
                        >What's your return policy?</Accordion.Trigger
                    >
                    <Accordion.Content>
                        We stand behind the quality of our coffee. If you're not
                        satisfied with your purchase, contact us within 30 days
                        for a full refund or replacement. Customer satisfaction
                        is our top priority.
                    </Accordion.Content>
                </Accordion.Item>
            </Accordion.Root>
        </div>
    </section>
</main>

<Footer />
