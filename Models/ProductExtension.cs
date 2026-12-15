using Avalonia.Media.Imaging;
using System;
using System.IO;

namespace AvaloniaApplication1.Entities
{
    public partial class Product
    {
        public Bitmap ImagePath
        {
            get
            {
                try
                {
                    // Если в базе пусто, ставим заглушку
                    string fileName = string.IsNullOrEmpty(Image) ? "picture.png" : Image;
                    
                    // Ищем файл в папке import
                    string path = Path.Combine(Environment.CurrentDirectory, "import", fileName);
                    
                    if (File.Exists(path))
                        return new Bitmap(path);
                    
                    return null; 
                }
                catch
                {
                    return null;
                }
            }
        }
    }
}