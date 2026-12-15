using System;
using System.Collections.Generic;

namespace AvaloniaApplication1.Entities;

public partial class Category
{
    public uint Id { get; set; }

    public string Name { get; set; } = null!;

    public virtual ICollection<Product> Products { get; set; } = new List<Product>();

    public virtual ICollection<Subcategory> Subcategories { get; set; } = new List<Subcategory>();
}
