<script lang="ts">
    import { Button } from "$lib/components/ui/button";
    import * as Sheet from "$lib/components/ui/sheet";
    import { Coffee, ShoppingCart, X, Plus, Minus, Menu } from "lucide-svelte";
    import { Motion } from "svelte-motion";

    let cartOpen = $state(false);
    let mobileMenuOpen = $state(false);
    let cartItems = $state([
        {
            id: 1,
            name: "House Blend",
            price: 12.99,
            quantity: 2,
            image: "https://images.unsplash.com/photo-1559056199-641a0ac8b55e?w=400",
        },
        {
            id: 2,
            name: "Dark Roast",
            price: 14.99,
            quantity: 1,
            image: "https://images.unsplash.com/photo-1514432324607-a09d9b4aefdd?w=400",
        },
    ]);

    const total = $derived(
        cartItems.reduce((sum, item) => sum + item.price * item.quantity, 0),
    );
    const itemCount = $derived(
        cartItems.reduce((sum, item) => sum + item.quantity, 0),
    );
</script>

<header
    class="sticky top-0 z-[100] w-full border-b border-border/40 bg-background/95 backdrop-blur supports-[backdrop-filter]:bg-background/80"
>
    <div
        class="container max-w-7xl mx-auto flex h-16 items-center px-6 justify-between relative"
    >
        <!-- Left: Mobile Menu Button / Desktop Navigation -->
        <div class="flex items-center">
            <!-- Mobile Menu Button -->
            <Button
                variant="ghost"
                size="icon"
                class="md:hidden relative z-[110]"
                onclick={(e: MouseEvent) => {
                    e.stopPropagation();
                    mobileMenuOpen = !mobileMenuOpen;
                }}
            >
                {#if mobileMenuOpen}
                    <X class="h-5 w-5" />
                {:else}
                    <Menu class="h-5 w-5" />
                {/if}
                <span class="sr-only">Menu</span>
            </Button>

            <!-- Desktop Navigation -->
            <nav class="hidden md:flex items-center space-x-8">
                <a
                    href="/"
                    class="text-sm font-medium text-foreground transition-colors hover:text-foreground/60"
                    >Home</a
                >
                <a
                    href="/products"
                    class="text-sm font-medium text-foreground transition-colors hover:text-foreground/60"
                    >Coffee</a
                >
                <a
                    href="#about"
                    class="text-sm font-medium text-foreground transition-colors hover:text-foreground/60"
                    >About</a
                >
            </nav>
        </div>

        <!-- Center: Logo -->
        <a
            href="/"
            class="flex items-center space-x-2 absolute left-1/2 transform -translate-x-1/2"
        >
            <Coffee class="h-5 w-5" />
            <span class="font-semibold text-lg tracking-tight"
                >Windward Coffee Collective</span
            >
        </a>

        <!-- Right: Cart -->
        <div class="flex items-center space-x-4">
            <Button
                variant="ghost"
                size="icon"
                class="relative"
                onclick={() => (cartOpen = true)}
            >
                <ShoppingCart class="h-5 w-5" />
                {#if itemCount > 0}
                    <span
                        class="absolute -top-1 -right-1 h-5 w-5 rounded-full bg-primary text-primary-foreground text-xs flex items-center justify-center"
                    >
                        {itemCount}
                    </span>
                {/if}
                <span class="sr-only">Cart</span>
            </Button>
        </div>
    </div>
</header>

<!-- Mobile Navigation Menu -->
<Sheet.Root
    open={mobileMenuOpen}
    onOpenChange={(open: boolean) => (mobileMenuOpen = open)}
>
    <Sheet.Content side="left" class="w-[300px]">
        <Sheet.Header>
            <Motion
                initial={{ opacity: 0, y: -20 }}
                animate={{ opacity: 1, y: 0 }}
                transition={{ duration: 0.3 }}
            >
                <Sheet.Title class="flex items-center gap-2">
                    <Coffee class="h-5 w-5" />
                    Windward Coffee Collective
                </Sheet.Title>
            </Motion>
        </Sheet.Header>

        <nav class="flex flex-col gap-4 mt-8">
            <Motion
                initial={{ opacity: 0, x: -30 }}
                animate={{ opacity: 1, x: 0 }}
                transition={{ duration: 0.3, delay: 0.1 }}
            >
                <a
                    href="/"
                    class="text-lg font-medium text-foreground transition-colors hover:text-foreground/60 px-2 py-3"
                    onclick={() => (mobileMenuOpen = false)}>Home</a
                >
            </Motion>

            <Motion
                initial={{ opacity: 0, x: -30 }}
                animate={{ opacity: 1, x: 0 }}
                transition={{ duration: 0.3, delay: 0.2 }}
            >
                <a
                    href="/products"
                    class="text-lg font-medium text-foreground transition-colors hover:text-foreground/60 px-2 py-3"
                    onclick={() => (mobileMenuOpen = false)}>Coffee</a
                >
            </Motion>

            <Motion
                initial={{ opacity: 0, x: -30 }}
                animate={{ opacity: 1, x: 0 }}
                transition={{ duration: 0.3, delay: 0.3 }}
            >
                <a
                    href="#about"
                    class="text-lg font-medium text-foreground transition-colors hover:text-foreground/60 px-2 py-3"
                    onclick={() => (mobileMenuOpen = false)}>About</a
                >
            </Motion>
        </nav>
    </Sheet.Content>
</Sheet.Root>

<Sheet.Root open={cartOpen} onOpenChange={(open: boolean) => (cartOpen = open)}>
    <Sheet.Content side="right" class="w-full sm:max-w-lg">
        <Sheet.Header>
            <Sheet.Title>Shopping Cart</Sheet.Title>
            <Sheet.Description>
                {itemCount}
                {itemCount === 1 ? "item" : "items"} in your cart
            </Sheet.Description>
        </Sheet.Header>

        <div class="flex flex-col gap-4 py-6">
            {#if cartItems.length === 0}
                <div
                    class="flex flex-col items-center justify-center py-12 text-center"
                >
                    <ShoppingCart
                        class="h-16 w-16 text-muted-foreground/50 mb-4"
                    />
                    <p class="text-muted-foreground">Your cart is empty</p>
                </div>
            {:else}
                <div class="flex flex-col gap-4 flex-1 overflow-auto">
                    {#each cartItems as item (item.id)}
                        <div class="flex gap-4 border rounded-lg p-4">
                            <img
                                src={item.image}
                                alt={item.name}
                                class="w-20 h-20 object-cover rounded"
                            />
                            <div class="flex-1">
                                <h4 class="font-semibold">{item.name}</h4>
                                <p class="text-sm text-muted-foreground">
                                    ${item.price.toFixed(2)}
                                </p>
                                <div class="flex items-center gap-2 mt-2">
                                    <Button
                                        variant="outline"
                                        size="icon"
                                        class="h-8 w-8"
                                        onclick={() => {
                                            if (item.quantity > 1) {
                                                item.quantity--;
                                            }
                                        }}
                                    >
                                        <Minus class="h-4 w-4" />
                                    </Button>
                                    <span class="w-8 text-center"
                                        >{item.quantity}</span
                                    >
                                    <Button
                                        variant="outline"
                                        size="icon"
                                        class="h-8 w-8"
                                        onclick={() => item.quantity++}
                                    >
                                        <Plus class="h-4 w-4" />
                                    </Button>
                                </div>
                            </div>
                            <Button
                                variant="ghost"
                                size="icon"
                                class="h-8 w-8"
                                onclick={() => {
                                    cartItems = cartItems.filter(
                                        (i) => i.id !== item.id,
                                    );
                                }}
                            >
                                <X class="h-4 w-4" />
                            </Button>
                        </div>
                    {/each}
                </div>
            {/if}
        </div>

        <Sheet.Footer class="border-t pt-6">
            <div class="flex flex-col gap-4 w-full">
                <div class="flex justify-between text-lg font-semibold">
                    <span>Total:</span>
                    <span>${total.toFixed(2)}</span>
                </div>
                <Button
                    class="w-full"
                    size="lg"
                    disabled={cartItems.length === 0}
                >
                    Checkout
                </Button>
            </div>
        </Sheet.Footer>
    </Sheet.Content>
</Sheet.Root>
