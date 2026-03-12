from PIL import Image
import os

# Load the original logo
logo = Image.open('assets/logo.png')

# Define icon sizes
sizes = {
    'mipmap-mdpi': 48,
    'mipmap-hdpi': 72,
    'mipmap-xhdpi': 96,
    'mipmap-xxhdpi': 144,
    'mipmap-xxxhdpi': 192
}

# Base path
base_path = 'android/app/src/main/res'

# Generate icons for each size
for folder, size in sizes.items():
    folder_path = os.path.join(base_path, folder)
    os.makedirs(folder_path, exist_ok=True)
    
    # Resize with high-quality resampling
    resized = logo.resize((size, size), Image.Resampling.LANCZOS)
    
    # Save the icon
    output_path = os.path.join(folder_path, 'ic_launcher.png')
    resized.save(output_path, 'PNG', optimize=True, quality=100)
    print(f'Created: {output_path} ({size}x{size})')

print('\nAll icons generated successfully!')
