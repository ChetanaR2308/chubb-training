
const loadProductsBtn =
    document.getElementById("loadProductsBtn");

const statusText =
    document.getElementById("status");

const productContainer =
    document.getElementById("productContainer");


async function loadProducts() {

    try {

        // Display loading message
        statusText.textContent = "Loading products...";

        loadProductsBtn.disabled = true;

        productContainer.innerHTML = "";


        // Fetch products from REST API
        const response = await fetch(
            "https://dummyjson.com/products?limit=12"
        );


        if (!response.ok) {
            throw new Error("Could not fetch products.");
        }


        // Convert JSON response into JavaScript object
        const data = await response.json();

        const products = data.products;


        // Loop through all products
        products.forEach(product => {

            // Create product card
            const card = document.createElement("article");

            card.className = "product-card";


            // Product image
            const image = document.createElement("img");

            image.className = "product-image";

            image.src = product.thumbnail || product.images?.[0] || "";

            image.alt = product.title;

            image.loading = "lazy";


            // Product name
            const title = document.createElement("h2");

            title.className = "product-title";

            title.textContent = product.title;


            // Product category
            const category = document.createElement("p");

            category.className = "product-category";

            category.textContent = product.category;


            // Product price
            const price = document.createElement("p");

            price.className = "product-price";

            price.textContent = `$${product.price.toFixed(2)}`;


            // Product rating
            const rating = document.createElement("p");

            rating.className = "product-rating";

            rating.textContent =
                `Rating: ${product.rating}/5`;


            // Product stock
            const stock = document.createElement("p");

            stock.className = "product-stock";

            stock.textContent =
                `Stock: ${product.stock}`;


            // Add elements to product card
            card.append(
                image,
                title,
                category,
                price,
                rating,
                stock
            );


            // Add card to website
            productContainer.appendChild(card);

        });


        // Display number of products loaded
        statusText.textContent =
            `${products.length} products loaded`;

    }

    catch (error) {

        statusText.textContent = error.message;

    }

    finally {

        loadProductsBtn.disabled = false;

    }

}


// Execute function when button is clicked
loadProductsBtn.addEventListener(
    "click",
    loadProducts
);
