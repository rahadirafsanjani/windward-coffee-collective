# AI Brief: Coffee Shop Single Page Application

## Project Overview
Build a Single Page Application (SPA) for a coffee shop using Svelte (SvelteKit). The application will feature a landing page with specific sections and a separate products page. Data will be sourced entirely from a JSON file. The project will be containerized using Docker and styled with shadcn-svelte.

## Technology Stack
- **Framework**: SvelteKit (Svelte 5)
- **Styling**: Tailwind CSS, shadcn-svelte
- **Data Source**: JSON file (static data)
- **Deployment**: Docker (Dockerfile & docker-compose)

## Application Structure

### 1. Landing Page (Home)
The landing page should be designed to captivate the user and drive sales.

- **Header**:
  - Navigation links (Home, Products, Contact).
  - Logo/Brand Name.
  - Cart icon (optional but recommended).

- **Hero Section**:
  - **Hook**: Compelling headline about coffee (e.g., "Experience the Perfect Brew").
  - Call to Action (CTA) button.
  - Background image or illustration.

- **Main Section (Best 8 Products)**:
  - Grid layout displaying the top 8 coffee products.
  - Each item should show: Image, Name, Price, and "Add to Cart" button.
  - Data sourced from `data.json`.

- **Contact Section**:
  - Simple layout encouraging purchase.
  - **Action**: Email link (e.g., `mailto:orders@coffeeshop.com`).

- **Testimonials Section**:
  - Display 6 testimonials.
  - Format: 1 line of text per testimonial + Author name.
  - Layout: Grid or Carousel.

- **Footer**:
  - Copyright information.
  - Social media links.
  - Quick links.

### 2. Products Page
- **All Products List**:
  - A comprehensive list of all available coffee products.
  - Filter/Sort options (optional).
  - Grid layout similar to the Main Section.

## Data Structure (`data.json`)
The application will use a single JSON file to store data.

```json
{
  "products": [
    {
      "id": 1,
      "name": "Espresso Roast",
      "price": 15.00,
      "image": "/images/espresso.jpg",
      "isBestSeller": true
    },
    ...
  ],
  "testimonials": [
    {
      "id": 1,
      "text": "Best coffee I've ever had!",
      "author": "Jane Doe"
    },
    ...
  ]
}
```

## Styling & Design
- **Library**: `shadcn-svelte` for UI components.
- **Theme**: Modern, clean, and coffee-inspired colors (browns, creams, dark accents).
- **Responsiveness**: Fully responsive design for mobile, tablet, and desktop.

## Dockerization
- **Dockerfile**: Multi-stage build for optimized production image.
- **docker-compose.yml**: Configuration to run the application easily.

## Implementation Steps
1.  **Setup**: Initialize SvelteKit project, install Tailwind CSS and shadcn-svelte.
2.  **Data**: Create `data.json` with dummy content.
3.  **Components**: Build reusable components (ProductCard, TestimonialCard).
4.  **Pages**: Implement Home and Products pages.
5.  **Docker**: Create Docker configuration files.
6.  **Review**: Verify design and functionality.
