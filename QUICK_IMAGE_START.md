# Quick Start: Add Your First Images (10 Minutes)

Follow these steps to add real henna photos to your app.

## Step 1: Prepare Your Images (3 minutes)

### Find or Create Images:

1. **Portfolio Categories** - Need 1 image for each:
   - Bridal Henna (wedding designs)
   - Henna Party (group events)
   - Henna Stains (color results)
   - Feet Henna (foot designs)
   - Simple Strips (minimalist designs)
   - Mandala Designs (geometric patterns)

2. **Optimize Images:**
   - Size: 800x800px (square) or 1200x800px (landscape)
   - Format: JPG (smaller) or PNG (if transparency needed)
   - File size: Keep under 500KB each
   - Use: TinyPNG.com or Squoosh.app to compress

### Example Image Names:
```
bridal_main.jpg      ← Main bridal category thumbnail
bridal_1.jpg         ← Gallery image 1
bridal_2.jpg         ← Gallery image 2
feet_main.jpg        ← Feet category thumbnail
feet_1.jpg           ← Gallery image 1
home_hero.jpg        ← Home screen banner
```

---

## Step 2: Add Images to Xcode (5 minutes)

### Method 1: Drag & Drop (Easiest)

1. **Open Xcode**
2. **Navigate to:** `Amrita-Henna-IOS` folder in left sidebar
3. **Right-click** → New Group → Name it "Images"
4. **Drag your images** into the Images folder
5. **Check:** ✅ "Copy items if needed"
6. **Check:** ✅ "Amrita-Henna-IOS" target
7. Click **Finish**

### Method 2: Assets Catalog (Better for App Store)

1. **Open Xcode**
2. **Click:** `Assets.xcassets` in left sidebar
3. **Right-click** in the white area → **New Image Set**
4. **Name it:** "bridal_main" (without extension)
5. **Drag your image** to the **1x** box
6. **Repeat** for all images

**Recommended naming:**
```
Assets.xcassets/
├── Portfolio/
│   ├── bridal_main
│   ├── bridal_1
│   ├── bridal_2
│   ├── party_main
│   ├── feet_main
│   ├── mandala_main
│   └── strips_main
├── Home/
│   ├── home_hero
│   ├── featured_1
│   └── featured_2
└── AppIcon
```

---

## Step 3: Update Code to Use Images (2 minutes)

### Option A: Use Updated Portfolio View (Automatic)

I created `PortfolioView_WithImages.swift` that automatically:
- ✅ Tries to load from Assets first
- ✅ Falls back to remote URL if starts with "http"
- ✅ Shows gradient placeholder if no image

**To use it:**

1. **Delete old file:**
   - Right-click `PortfolioView.swift` → Delete → Move to Trash

2. **Rename new file:**
   - Right-click `PortfolioView_WithImages.swift`
   - Refactor → Rename
   - Change to: `PortfolioView.swift`

3. **Build & Run:** ⌘ + R

**That's it!** Your images will show automatically if they exist.

### Option B: Manual Update (More Control)

**Update `AppData.swift`:**

```swift
let portfolioCategories: [PortfolioCategory] = [
    PortfolioCategory(
        name: "Bridal Henna",
        imageName: "bridal_main",  // ← Name from Assets (no .jpg)
        description: "Wedding-specific mehndi designs"
    ),
    PortfolioCategory(
        name: "Henna Party Designs",
        imageName: "party_main",   // ← Add your image name
        description: "Group event and celebration work"
    ),
    // ... update rest
]
```

---

## Step 4: Test Your Images

1. **Build the app:** ⌘ + B
2. **Run on simulator:** ⌘ + R
3. **Go to Portfolio tab**
4. **See your images!** 🎉

### If Images Don't Show:

**Check:**
- ✅ Image is in Assets.xcassets or Images folder
- ✅ Image name matches exactly (case-sensitive!)
- ✅ Image is added to "Amrita-Henna-IOS" target
- ✅ No file extension in code (use "bridal_main" not "bridal_main.jpg")

**Quick Fix:**
1. Click image in Assets
2. Check right panel → Target Membership
3. ✅ Check "Amrita-Henna-IOS"

---

## Image Naming Convention

### For Best Results:

```
✅ Good Names:
bridal_main.jpg          ← Category thumbnail
bridal_1.jpg             ← First gallery image
bridal_2.jpg             ← Second gallery image
feet_main.jpg
feet_1.jpg
home_hero.jpg
featured_work_1.jpg

❌ Bad Names:
IMG_1234.JPG            ← Not descriptive
photo.jpg               ← Too generic
my image (1).jpg        ← Spaces and special chars
Bridal.jpg              ← Inconsistent capitalization
```

**Tip:** Use lowercase, underscores for spaces, descriptive names.

---

## Adding More Images to Gallery

### Current Setup:
Each category shows 12 placeholder images.

### To Add Real Gallery Images:

**Option 1: Numbered Images (Easiest)**

1. Name your images: `bridal_1.jpg`, `bridal_2.jpg`, ... `bridal_12.jpg`
2. Add to Assets with same names
3. The code automatically finds them!

**Option 2: Custom Image List**

Update `AppData.swift`:

```swift
struct PortfolioCategory: Identifiable {
    let id = UUID()
    let name: String
    let imageName: String
    let description: String
    let galleryImages: [String]?  // ← Add this

    init(name: String, imageName: String, description: String, galleryImages: [String]? = nil) {
        self.name = name
        self.imageName = imageName
        self.description = description
        self.galleryImages = galleryImages
    }
}

// Then specify exact images:
PortfolioCategory(
    name: "Bridal Henna",
    imageName: "bridal_main",
    description: "Wedding designs",
    galleryImages: ["bridal_1", "bridal_2", "bridal_3", ...]
)
```

---

## Adding Home Screen Images

### Update `HomeView.swift`:

**Replace the gradient hero section:**

```swift
// Find this section (around line 30):
RoundedRectangle(cornerRadius: 16)
    .fill(LinearGradient(colors: [.orange.opacity(0.3), .pink.opacity(0.3)], ...))

// Replace with:
Image("home_hero")  // ← Your image name
    .resizable()
    .scaledToFill()
    .frame(height: 240)
    .clipShape(RoundedRectangle(cornerRadius: 16))
    .overlay(
        VStack {
            Image(systemName: "sparkles")
                .font(.system(size: 60))
                .foregroundColor(.white)
            Text("20+ Years of Experience")
                .font(.headline)
                .foregroundColor(.white)
                .padding()
                .background(Color.black.opacity(0.5))
                .cornerRadius(8)
        }
    )
```

**Update Instagram preview:**

```swift
// Find the Instagram section (around line 100):
HStack(spacing: 12) {
    ForEach(["featured_1", "featured_2", "featured_3"], id: \.self) { imageName in
        Image(imageName)
            .resizable()
            .scaledToFill()
            .frame(height: 120)
            .clipShape(RoundedRectangle(cornerRadius: 12))
    }
}
```

---

## Common Issues & Solutions

### "Image not found"

**Solution:**
```swift
// Add default fallback
if let image = UIImage(named: "bridal_main") {
    Image(uiImage: image)
} else {
    Image(systemName: "photo")  // Fallback icon
}
```

### "Images are blurry"

**Problem:** Low resolution
**Solution:** Use @2x and @3x versions:
- Add `bridal_main.jpg` to 1x
- Add `bridal_main@2x.jpg` to 2x (2x resolution)
- Add `bridal_main@3x.jpg` to 3x (3x resolution)

### "App size too large"

**Problem:** Too many/large images
**Solutions:**
1. Compress images (TinyPNG.com)
2. Use remote URLs instead
3. Add images gradually
4. Keep each image under 500KB

### "Can't find Assets.xcassets"

**Location:** In Xcode left sidebar → `Amrita-Henna-IOS` → `Assets.xcassets`

If missing:
1. File → New → File
2. Resource → Asset Catalog
3. Name: Assets

---

## Next Steps

### After Adding Images:

1. ✅ Test on simulator
2. ✅ Test on real device
3. ✅ Check loading speed
4. ✅ Verify all images show
5. ✅ Test offline (bundled images should work)

### Want to Add More?

**Option 1: Keep Adding to Assets** (Offline, fast)
- Good for < 50 images
- App size ~5-20MB

**Option 2: Use Firebase/Cloudinary** (Online, unlimited)
- Good for > 50 images
- See `IMAGE_MANAGEMENT_GUIDE.md`
- Can update without app update

**Option 3: Hybrid Approach** (Best of both)
- Category thumbnails: Bundled
- Gallery images: Remote URLs
- Home hero: Bundled
- New work: Remote

---

## Checklist

Before submitting to App Store:

- [ ] All images optimized (< 500KB each)
- [ ] Images are high quality (not pixelated)
- [ ] Tested on various screen sizes
- [ ] Loading states work (for remote images)
- [ ] Placeholder/fallback images in place
- [ ] No copyrighted images used
- [ ] Images represent your actual work

---

## Quick Reference

**Add Image:**
1. Drag to Assets.xcassets
2. Use in code: `Image("name")`

**Remote Image:**
```swift
AsyncImage(url: URL(string: "https://..."))
```

**Check if Image Exists:**
```swift
if UIImage(named: "image_name") != nil {
    // Image exists
}
```

**Image Sizes:**
- Thumbnails: 400x400px
- Gallery: 800x800px
- Hero: 1200x800px
- App Icon: 1024x1024px

---

**Need help?** Check `IMAGE_MANAGEMENT_GUIDE.md` for:
- Remote image setup
- Firebase Storage
- Cloudinary integration
- Advanced image features

**Ready to add images?** Start with Step 1! 📸
