using System;
using System.Collections.Generic;

namespace AvaloniaApplication1.Entities;

public partial class Product
{
    public uint Id { get; set; }

    public uint CategoryId { get; set; }

    public uint SubcategoryId { get; set; }

    public uint ManufactureId { get; set; }

    public string Image { get; set; } = null!;

    public string Name { get; set; } = null!;

    public string? Description { get; set; }

    public string? Composition { get; set; }

    public decimal Price { get; set; }

    public string? SizeRange { get; set; }

    public virtual Category Category { get; set; } = null!;

    public virtual Manufacturer Manufacture { get; set; } = null!;

    public virtual ICollection<OrderItem> OrderItems { get; set; } = new List<OrderItem>();

    public virtual ICollection<ProductStock> ProductStocks { get; set; } = new List<ProductStock>();

    public virtual Subcategory Subcategory { get; set; } = null!;
}
