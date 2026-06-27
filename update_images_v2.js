const fs = require('fs');
const path = require('path');

const productsDir = path.join(__dirname, 'server', 'database', 'products');

// Using Pexels & Pixabay via direct high-quality CDN links for stability
const imageMap = {
    'Burgers': [
        'https://images.pexels.com/photos/1639562/pexels-photo-1639562.jpeg?auto=compress&cs=tinysrgb&w=800',
        'https://images.pexels.com/photos/1199957/pexels-photo-1199957.jpeg?auto=compress&cs=tinysrgb&w=800'
    ],
    'Pizza': [
        'https://images.pexels.com/photos/1146760/pexels-photo-1146760.jpeg?auto=compress&cs=tinysrgb&w=800',
        'https://images.pexels.com/photos/825661/pexels-photo-825661.jpeg?auto=compress&cs=tinysrgb&w=800'
    ],
    'Drinks': [
        'https://images.pexels.com/photos/1213391/pexels-photo-1213391.jpeg?auto=compress&cs=tinysrgb&w=800',
        'https://images.pexels.com/photos/338713/pexels-photo-338713.jpeg?auto=compress&cs=tinysrgb&w=800'
    ],
    'Chinese': [
        'https://images.pexels.com/photos/1907228/pexels-photo-1907228.jpeg?auto=compress&cs=tinysrgb&w=800',
        'https://images.pexels.com/photos/2347311/pexels-photo-2347311.jpeg?auto=compress&cs=tinysrgb&w=800'
    ],
    'Desi': [
        'https://images.pexels.com/photos/2474661/pexels-photo-2474661.jpeg?auto=compress&cs=tinysrgb&w=800',
        'https://images.pexels.com/photos/9609835/pexels-photo-9609835.jpeg?auto=compress&cs=tinysrgb&w=800'
    ],
    'Desserts': [
        'https://images.pexels.com/photos/1126359/pexels-photo-1126359.jpeg?auto=compress&cs=tinysrgb&w=800',
        'https://images.pexels.com/photos/291528/pexels-photo-291528.jpeg?auto=compress&cs=tinysrgb&w=800'
    ],
    'Fast Food': [
        'https://images.pexels.com/photos/1583884/pexels-photo-1583884.jpeg?auto=compress&cs=tinysrgb&w=800',
        'https://images.pexels.com/photos/1893556/pexels-photo-1893556.jpeg?auto=compress&cs=tinysrgb&w=800'
    ],
    'default': [
        'https://images.pexels.com/photos/1640777/pexels-photo-1640777.jpeg?auto=compress&cs=tinysrgb&w=800'
    ]
};

function updateAllProductImages() {
    if (!fs.existsSync(productsDir)) {
        console.error('Products directory not found!');
        return;
    }

    let count = 0;

    const processDirectory = (dir) => {
        const files = fs.readdirSync(dir);
        files.forEach(file => {
            const filePath = path.join(dir, file);
            if (fs.statSync(filePath).isDirectory()) {
                processDirectory(filePath);
            } else if (file.endsWith('.json')) {
                const data = JSON.parse(fs.readFileSync(filePath, 'utf8'));
                
                const category = data.category || 'default';
                const imagesList = imageMap[category] || imageMap['default'];
                
                // Use the first image from the list, or fallback
                const newImage = imagesList[Math.floor(Math.random() * imagesList.length)];
                
                data.images = [newImage];
                
                fs.writeFileSync(filePath, JSON.stringify(data, null, 2));
                console.log(`Updated: ${data.name} [${category}] -> ${newImage.substring(0, 50)}...`);
                count++;
            }
        });
    };

    processDirectory(productsDir);
    console.log(`\nSuccess: Updated ${count} products with new Pexels images.`);
}

updateAllProductImages();
