<script lang="ts">
    import { Coffee } from "lucide-svelte";
</script>

<footer class="border-t border-border/40 bg-background">
    <div class="container max-w-7xl mx-auto px-6 py-16">
        <div class="grid grid-cols-1 md:grid-cols-4 gap-12">
            <div class="md:col-span-2">
                <div class="flex items-center gap-2 mb-4">
                    <Coffee class="h-5 w-5" />
                    <span class="font-semibold text-lg">Windward Coffee Collective</span>
                </div>
                <p class="text-muted-foreground text-sm max-w-md">
                    Specialty coffee roastery committed to quality,
                    transparency, and sustainability—creating exceptional coffee
                    experiences from farmer to guest.
                </p>
            </div>

            <div>
                <h4 class="font-semibold mb-4 text-sm">Company</h4>
                <ul class="space-y-2 text-sm text-muted-foreground">
                    <li>
                        <a
                            href="#about"
                            class="hover:text-foreground transition-colors"
                            >About Us</a
                        >
                    </li>
                    <li>
                        <a
                            href="/products"
                            class="hover:text-foreground transition-colors"
                            >Our Coffee</a
                        >
                    </li>
                    <li>
                        <a
                            href="/cafes"
                            class="hover:text-foreground transition-colors"
                            >Cafés</a
                        >
                    </li>
                </ul>
            </div>

            <div>
                <h4 class="font-semibold mb-4 text-sm">Customer Support</h4>
                <ul class="space-y-2 text-sm text-muted-foreground">
                    <li>
                        <a
                            href="mailto:hello@coffeecollective.com"
                            class="hover:text-foreground transition-colors"
                            >Contact</a
                        >
                    </li>
                    <li>
                        <a
                            href="/shipping"
                            class="hover:text-foreground transition-colors"
                            >Shipping</a
                        >
                    </li>
                    <li>
                        <a
                            href="/returns"
                            class="hover:text-foreground transition-colors"
                            >Returns</a
                        >
                    </li>
                </ul>
            </div>
        </div>

        <div class="mt-12 pt-8 border-t border-border/40">
            <p class="text-sm text-muted-foreground text-center">
                © 2025 Windward Coffee Collective. All rights reserved.
            </p>
        </div>
    </div>
</footer>
