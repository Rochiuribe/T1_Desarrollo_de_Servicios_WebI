namespace DSW1_T1_URIBE_ROSA.Models
{
    public class Articulos
    {
        public string cod_art { get; set; } = null!;
        public string nom_art { get; set; } = null!;
        public string uni_med { get; set; } = null!;
        public decimal pre_art { get; set; }
        public int stk_art { get; set; }
        public int cod_cat { get; set; }
        public string? nom_cat { get; set; }
    }
}
