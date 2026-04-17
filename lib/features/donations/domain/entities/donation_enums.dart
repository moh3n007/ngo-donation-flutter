/// Domain donation type (see `docs/enum-mapping.md` — Cash = 1, InKind = 2).
enum DonationTypeKind { cash, inKind, unknown }

/// Domain donation status (Pending = 1, Verified = 2, Rejected = 3).
enum DonationStatusKind { pending, verified, rejected, unknown }
