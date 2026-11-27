pragma Singleton
import QtQuick

Item {
    id: brandTheme

    // =========================================================================
    // FONT LOADERS
    // =========================================================================

    // 1. Nothing OS
    FontLoader {
        id: nothingNdot
        source: "../assets/fonts/nothing/Ndot57-Regular.otf"
    }
    FontLoader {
        id: nothingNType
        source: "../assets/fonts/nothing/NType82-Regular.otf"
    }
    FontLoader {
        id: nothingHeadline
        source: "../assets/fonts/nothing/NType82-Headline.otf"
    }

    // 2. Google Pixel (Default)
    FontLoader {
        id: googleRegular
        source: "../assets/fonts/google/GoogleSans-Regular.ttf"
    }
    FontLoader {
        id: googleBold
        source: "../assets/fonts/google/GoogleSans-Bold.ttf"
    }

    // 3. OnePlus / Oppo
    FontLoader {
        id: oneplusRegular
        source: "../assets/fonts/oneplus/OPlusSans31En-Regular.ttf"
    }
    FontLoader {
        id: oneplusBold
        source: "../assets/fonts/oneplus/OPlusSans31En-Bold.ttf"
    }

    // 4. Samsung (One UI)
    FontLoader {
        id: samsungRegular
        source: "../assets/fonts/samsung/SamsungOne-400.ttf"
    }
    FontLoader {
        id: samsungBold
        source: "../assets/fonts/samsung/SamsungOne-700.ttf"
    }

    // 5. Xiaomi (HyperOS)
    FontLoader {
        id: xiaomiRegular
        source: "../assets/fonts/xiaomi/MiSansLatin-Regular.ttf"
    }
    FontLoader {
        id: xiaomiBold
        source: "../assets/fonts/xiaomi/MiSansLatin-Bold.ttf"
    }

    // 6. Apple iOS
    FontLoader {
        id: appleRegular
        source: "../assets/fonts/apple/SF-Pro-Display-Regular.otf"
    }
    FontLoader {
        id: appleBold
        source: "../assets/fonts/apple/SF-Pro-Display-Bold.otf"
    }

    // 7. Huawei / Honor
    FontLoader {
        id: huaweiRegular
        source: "../assets/fonts/huawei/HarmonyOS_Sans_Regular.ttf"
    }
    FontLoader {
        id: huaweiBold
        source: "../assets/fonts/huawei/HarmonyOS_Sans_Bold.ttf"
    }

    // 8. Motorola
    FontLoader {
        id: motoRegular
        source: "../assets/fonts/motorola/Rookery-Regular.otf"
    }
    FontLoader {
        id: motoBold
        source: "../assets/fonts/motorola/Rookery-Bold.otf"
    }

    // 9. Sony
    FontLoader {
        id: sonyRegular
        source: "../assets/fonts/sony/SSTRg.TTF"
    }
    FontLoader {
        id: sonyBold
        source: "../assets/fonts/sony/SSTBold.TTF"
    }

    // 10. Honor
    FontLoader {
        id: honorRegular
        source: "../assets/fonts/honor/HONORSans-Regular.ttf"
    }
    FontLoader {
        id: honorBold
        source: "../assets/fonts/honor/HONORSans-Bold.ttf"
    }

    // =========================================================================
    // API HELPERS
    // =========================================================================

    // Display / Headline font family
    function titleFont(brand) {
        brand = (brand || "google").toLowerCase()
        if (brand === "nothing") return (nothingNdot.status === FontLoader.Ready && nothingNdot.name) ? nothingNdot.name : "JetBrains Mono"
        if (brand === "oneplus" || brand === "oppo" || brand === "realme") return (oneplusBold.status === FontLoader.Ready && oneplusBold.name) ? oneplusBold.name : "JetBrains Mono"
        if (brand === "samsung") return (samsungBold.status === FontLoader.Ready && samsungBold.name) ? samsungBold.name : "JetBrains Mono"
        if (brand === "xiaomi") return (xiaomiBold.status === FontLoader.Ready && xiaomiBold.name) ? xiaomiBold.name : "JetBrains Mono"
        if (brand === "apple") return (appleBold.status === FontLoader.Ready && appleBold.name) ? appleBold.name : "JetBrains Mono"
        if (brand === "huawei") return (huaweiBold.status === FontLoader.Ready && huaweiBold.name) ? huaweiBold.name : "JetBrains Mono"
        if (brand === "honor") return (honorBold.status === FontLoader.Ready && honorBold.name) ? honorBold.name : "JetBrains Mono"
        if (brand === "motorola") return (motoBold.status === FontLoader.Ready && motoBold.name) ? motoBold.name : "JetBrains Mono"
        if (brand === "sony") return (sonyBold.status === FontLoader.Ready && sonyBold.name) ? sonyBold.name : "JetBrains Mono"
        return (googleBold.status === FontLoader.Ready && googleBold.name) ? googleBold.name : "JetBrains Mono"
    }

    // Body / Label font family
    function bodyFont(brand) {
        brand = (brand || "google").toLowerCase()
        if (brand === "nothing") return (nothingHeadline.status === FontLoader.Ready && nothingHeadline.name) ? nothingHeadline.name : ((nothingNType.status === FontLoader.Ready && nothingNType.name) ? nothingNType.name : "JetBrains Mono")
        if (brand === "oneplus" || brand === "oppo" || brand === "realme") return (oneplusRegular.status === FontLoader.Ready && oneplusRegular.name) ? oneplusRegular.name : "JetBrains Mono"
        if (brand === "samsung") return (samsungRegular.status === FontLoader.Ready && samsungRegular.name) ? samsungRegular.name : "JetBrains Mono"
        if (brand === "xiaomi") return (xiaomiRegular.status === FontLoader.Ready && xiaomiRegular.name) ? xiaomiRegular.name : "JetBrains Mono"
        if (brand === "apple") return (appleRegular.status === FontLoader.Ready && appleRegular.name) ? appleRegular.name : "JetBrains Mono"
        if (brand === "huawei") return (huaweiRegular.status === FontLoader.Ready && huaweiRegular.name) ? huaweiRegular.name : "JetBrains Mono"
        if (brand === "honor") return (honorRegular.status === FontLoader.Ready && honorRegular.name) ? honorRegular.name : "JetBrains Mono"
        if (brand === "motorola") return (motoRegular.status === FontLoader.Ready && motoRegular.name) ? motoRegular.name : "JetBrains Mono"
        if (brand === "sony") return (sonyRegular.status === FontLoader.Ready && sonyRegular.name) ? sonyRegular.name : "JetBrains Mono"
        return (googleRegular.status === FontLoader.Ready && googleRegular.name) ? googleRegular.name : "JetBrains Mono"
    }

    // Returns formatted clock markup (supports OnePlus Red "1" and Nothing dot style)
    function formatClock(brand, timeStr) {
        brand = (brand || "google").toLowerCase()
        if (brand === "oneplus") {
            // OnePlus Signature: Any digit '1' is colored red!
            return timeStr.replace(/1/g, "<font color='#eb0029'>1</font>")
        }
        return timeStr
    }

    // Brand accent color
    function brandAccent(brand, fallbackColor) {
        brand = (brand || "google").toLowerCase()
        if (brand === "nothing") return "#d71920" // Nothing Red
        if (brand === "oneplus") return "#eb0029" // OnePlus Red
        if (brand === "oppo") return "#008b47"    // Oppo Green
        if (brand === "realme") return "#ffc915"  // Realme Yellow
        if (brand === "apple") return "#34c759"   // iOS Green
        if (brand === "samsung") return "#2465e0" // One UI Blue
        if (brand === "xiaomi") return "#ff6700"  // Xiaomi Orange
        if (brand === "huawei" || brand === "honor") return "#cf0a2c"  // Huawei / Honor Red
        if (brand === "sony") return "#7a2b91"    // Xperia Purple
        if (brand === "motorola") return "#0082c3" // Moto Cyan
        return fallbackColor || "#a6e3a1"
    }
}
