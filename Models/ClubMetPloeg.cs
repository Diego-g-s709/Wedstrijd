using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace ITC2Wedstrijd.Models
{
    public class ClubMetPloeg
    {
        public int ClubId { get; set; }
        public string ClubNaam { get; set; }
        public List<Ploeg> Ploegen { get; set; } = new List<Ploeg>();
    }
}