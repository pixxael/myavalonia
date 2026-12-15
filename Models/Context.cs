using AvaloniaApplication1.Entities; // ВАЖНО: замените EducationDE на имя вашего проекта (AvaloniaApplication1)
using Microsoft.EntityFrameworkCore;
using System;

namespace AvaloniaApplication1.Models // Замените EducationDE на AvaloniaApplication1
{
    public class Context
    {
        // Имя класса (StruchkovContext) возьмите из папки Entities!
        // Вместо "ваша_база" подставьте реальное имя базы (struchkov)
        public static AnaContext Connect => new AnaContext(
            new DbContextOptionsBuilder<AnaContext>()
                .UseMySql("Server=localhost;Port=3306;Database=ana;Uid=root;Pwd=;", 
                          new MySqlServerVersion(new Version(8, 0, 0)))
                .Options
        );
    }
}