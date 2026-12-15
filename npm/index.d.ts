declare module '@apiverve/geocoding' {
  export interface geocodingOptions {
    api_key: string;
    secure?: boolean;
  }

  /**
   * Describes fields the current plan does not unlock. Locked fields arrive as null
   * in `data`; `locked_fields` names them, using dot paths for nested fields.
   * Absent when the plan unlocks everything.
   */
  export interface PremiumInfo {
    message: string;
    upgrade_url: string;
    locked_fields: string[];
  }

  export interface geocodingResponse {
    status: string;
    error: string | null;
    data: GeocodingData;
    code?: number;
    premium?: PremiumInfo;
  }


  interface GeocodingData {
      query:       null | string;
      name:        null | string;
      matchLevel:  null | string;
      confidence:  number | null;
      latitude:    number | null;
      longitude:   number | null;
      placeType:   null | string;
      countryCode: null | string;
      country:     null | string;
      state:       null | string;
      stateCode:   null | string;
      county:      null | string;
      postcode:    null | string;
      population:  number | null;
      timezone:    null | string;
      matches:     number | null;
      alternates:  any[];
  }

  export default class geocodingWrapper {
    constructor(options: geocodingOptions);

    execute(callback: (error: any, data: geocodingResponse | null) => void): Promise<geocodingResponse>;
    execute(query: Record<string, any>, callback: (error: any, data: geocodingResponse | null) => void): Promise<geocodingResponse>;
    execute(query?: Record<string, any>): Promise<geocodingResponse>;
  }
}
