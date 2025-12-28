/**
 * Utility function to load images with fallback
 * @param {string} imagePath - Path to the image
 * @param {string} fallback - Fallback image path or text
 * @returns {string} - Image path or fallback
 */
export const loadImage = (imagePath, fallback = null) => {
  try {
    // In production, images should be in public folder
    // This function can be extended to check if image exists
    if (imagePath) {
      return imagePath;
    }
    // Return placeholder service URL if no fallback provided
    return fallback || 'https://via.placeholder.com/400x250?text=Image';
  } catch (error) {
    console.warn(`Failed to load image: ${imagePath}`, error);
    return fallback || 'https://via.placeholder.com/400x250?text=Image';
  }
};

/**
 * Get image path from images.json data
 * @param {object} imagesData - Images data object
 * @param {string} category - Category of image (e.g., 'programs', 'gallery')
 * @param {string} key - Key within category
 * @returns {string} - Image path
 */
export const getImagePath = (imagesData, category, key) => {
  if (!imagesData || !category || !key) {
    return '/images/placeholder.jpg';
  }
  
  if (category === 'programs' && imagesData.programs) {
    return imagesData.programs[key] || '/images/placeholder.jpg';
  }
  
  if (category === 'gallery' && imagesData.gallery) {
    return Array.isArray(imagesData.gallery) 
      ? imagesData.gallery[parseInt(key)] || '/images/placeholder.jpg'
      : '/images/placeholder.jpg';
  }
  
  return imagesData[category]?.[key] || '/images/placeholder.jpg';
};

