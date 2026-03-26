$source = @"
using System;
using System.Drawing;
using System.Drawing.Imaging;
using System.Runtime.InteropServices;

public class ImageP {
    public static void Process(string inFile, string outFile) {
        Bitmap bmp = new Bitmap(inFile);
        Bitmap clone = new Bitmap(bmp.Width, bmp.Height, PixelFormat.Format32bppArgb);
        using(Graphics g = Graphics.FromImage(clone)) { g.DrawImage(bmp, new Rectangle(0,0,bmp.Width,bmp.Height)); }
        bmp.Dispose();
        
        BitmapData data = clone.LockBits(new Rectangle(0,0,clone.Width,clone.Height), ImageLockMode.ReadWrite, PixelFormat.Format32bppArgb);
        int bytes = Math.Abs(data.Stride) * clone.Height;
        byte[] rgbValues = new byte[bytes];
        Marshal.Copy(data.Scan0, rgbValues, 0, bytes);
        for(int i=0; i<rgbValues.Length; i+=4) {
            // Check if B, G, R are very white (tolerance) - BGR order!
            if(rgbValues[i]>235 && rgbValues[i+1]>235 && rgbValues[i+2]>235) {
                rgbValues[i+3] = 0; // Set Alpha to 0
            }
        }
        Marshal.Copy(rgbValues, 0, data.Scan0, bytes);
        clone.UnlockBits(data);
        clone.Save(outFile, ImageFormat.Png);
        clone.Dispose();
    }
}
"@
Add-Type -TypeDefinition $source -ReferencedAssemblies System.Drawing
[ImageP]::Process("c:\Users\vinay\Downloads\dynamicRootDepth\src\assets\root.png", "c:\Users\vinay\Downloads\dynamicRootDepth\src\assets\root.png")
Write-Output "Transparency Processed Successfully"
