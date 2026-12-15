using System;
using System.Collections.Generic;

namespace AvaloniaApplication1.Entities;

public partial class Subcategory
{
    public uint Id { get; set; }

    public uint CategoryId { get; set; }

    public string Name { get; set; } = null!;

    public virtual Category Category { get; set; } = null!;

    public virtual ICollection<Product> Products { get; set; } = new List<Product>();
}
