function setupImagePreview() {
  const fileInput = document.querySelector('input[type="file"]');
  if (!fileInput) return;
  
  fileInput.addEventListener('change', function(e) {
    const preview = document.querySelector('.character-preview-image');
    if (!preview) return;
    preview.src = URL.createObjectURL(e.target.files[0]);
    preview.style.display = 'block';
  });
}

document.addEventListener('turbo:load', setupImagePreview);
document.addEventListener('turbo:render', setupImagePreview);