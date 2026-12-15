using System;
using System.Collections.Generic;
using System.Text;
using Newtonsoft.Json;

namespace APIVerve.API.Geocoding
{
    /// <summary>
    /// Query options for the Geocoding API
    /// </summary>
    public class GeocodingQueryOptions
    {
        /// <summary>
        /// A place name, optionally followed by a region or country after a comma (Springfield, IL or Paris, France), or a postal code (SW1A 1AA, 10115). Names in other languages match too (München)
        /// </summary>
        [JsonProperty("query")]
        public string Query { get; set; }

        /// <summary>
        /// Limit results to one country: two-letter ISO code (US, GB, DE) or English country name
        /// </summary>
        [JsonProperty("country")]
        public string Country { get; set; }

        /// <summary>
        /// Limit results to a state, province or region, by code (IL, ENG) or name (Illinois, Bavaria); a county or district name also matches
        /// </summary>
        [JsonProperty("state")]
        public string State { get; set; }

        /// <summary>
        /// Maximum results including the best match (1-20); free plans get up to 3
        /// </summary>
        [JsonProperty("limit")]
        public int? Limit { get; set; }
    }
}
