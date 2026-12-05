export type ListingKind = 'lost' | 'found'
export type ListingStatus = 'active' | 'returned' | 'archived'

export interface Listing {
  id: string
  owner_id: string
  title: string
  category: string
  kind: ListingKind
  location: string
  occurred_on: string
  description: string
  photo_path: string | null
  status: ListingStatus
  created_at: string
}

export interface Claim {
  id: string
  listing_id: string
  claimant_id: string
  message: string
  status: 'pending' | 'accepted' | 'declined' | 'closed'
  created_at: string
}
