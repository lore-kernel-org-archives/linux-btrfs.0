Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796111844;
	b=dntAM0El0gwzi2OC6vp+xpqdFgxwG/BJ6mEzWV/mRACg4RUzkEsWYJ90BYd44k48zzGH
	 i9kliqoOIY7pANTKXblSI090Y1k2fZU5AcIyhMHyA07joHsVu+yIpUe6b0d8bZahSY3kG
	 bn0n/z7OmDv/320ANQ0fQsBAYntRFpe2ybyxL1RovYaUHbRaVA2leAOmr4kDDRUSf+nP1
	 h0S9A2BoQF2hCwOGUh0KCsUatZKuxsUmsZVDopXf/d95Mexvl5sFR3pfyTBkG5mw8fETg
	 Kb28xiI+OOVs/M4FUuMW8KoEa7juJZ4BqlMuYOatXPcVIJexonfEl5TaEasO8aXRFXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796111844;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:Received:
	 Received:From:To:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding:X-Spam-Flag:
	 X-Spam-Level:X-Spamd-Result:X-Spam-Score;
	bh=QD8rWspXSCIFLaDTB2XR5TydYIfMw8p7/4hS7IYfhRY=;
	b=Svb7ncgx1dsX1DyH3364++8wkz5L/qXpV+NL749dBC5KrOX/K9zGdIey4TgYpK15Tur5
	 tR/neh/I1nDjDNnHOlNEsCNpRknBvK5ebbOQ7zWpHm0wG0K38370FS+yhuSngyI32sElE
	 lx6UsdSjXUJqLx25H3WU/oJHFfIzBNs26WKuvn9LLMEUdcYIaegFFxS/dNvJOQw5asG+k
	 QDxuSvkj8s2TBXuV/xQxbRNG9Ca90NmPNSzD6qfKduFbtCgLrmecpeI90y6xwMYKx4vRb
	 ydmUaO7sxLarogzmBc3uUAkQTuZb0TCa9Pgf33p1S66pKU2H0Ja/ra7n+ItvDvmglgA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b="Ktanc/cD";
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b="Ktanc/cD";
	arc=none smtp.remote-ip=195.135.223.130
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31640606A68C
	for <linux-btrfs@vger.kernel.org>; Tue,  1 Dec 2026 07:57:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 31640606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=Ktanc/cD;
	dkim=pass (1024-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=Ktanc/cD
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id 8B72C223AD
	for <linux-btrfs@vger.kernel.org>; Tue,  1 Dec 2026 07:57:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=susede1;
	t=1796111841; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=QD8rWspXSCIFLaDTB2XR5TydYIfMw8p7/4hS7IYfhRY=;
	b=Ktanc/cDxRqsG1oMgOdTwdV7JHXbgUUbJ3m+ECeJFRqfOfPtsBS71RO8KZwaIzV+Rk8ARb
	tovZ8lwh8y8zl2e+WMtLS+HRy+nueiBF33rVwmC1fIwyngl6MmNXJqmQOZANYRAHpPX1nb
	5gQCC8ddopCZnJj21jagH+dIyJ3pse8=
Authentication-Results: smtp-out1.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=susede1;
	t=1796111841; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=QD8rWspXSCIFLaDTB2XR5TydYIfMw8p7/4hS7IYfhRY=;
	b=Ktanc/cDxRqsG1oMgOdTwdV7JHXbgUUbJ3m+ECeJFRqfOfPtsBS71RO8KZwaIzV+Rk8ARb
	tovZ8lwh8y8zl2e+WMtLS+HRy+nueiBF33rVwmC1fIwyngl6MmNXJqmQOZANYRAHpPX1nb
	5gQCC8ddopCZnJj21jagH+dIyJ3pse8=
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 6F92E134E9
	for <linux-btrfs@vger.kernel.org>; Tue,  1 Dec 2026 07:57:20 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id WbkGJ9h9DmsnMgAAD6G6ig:T5
	(envelope-from <wqu@suse.com>)
	for <linux-btrfs@vger.kernel.org>; Tue, 01 Dec 2026 07:57:20 +0000
From: Qu Wenruo <wqu@suse.com>
To: linux-btrfs@vger.kernel.org
Subject: [PATCH 04/15] btrfs-progs: rust: fs: add superblock reading
Date: Tue,  1 Dec 2026 18:26:39 +1030
Message-ID: <f3259b7145ca7c8c47c03f6596c4a1ca22a1e2c3.1796111695.git.wqu@suse.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <cover.1796111695.git.wqu@suse.com>
References: <cover.1796111695.git.wqu@suse.com>
X-Mailing-List: linux-btrfs@vger.kernel.org
List-Id: <linux-btrfs.vger.kernel.org>
List-Post: <mailto:linux-btrfs@vger.kernel.org>
List-Help: <mailto:linux-btrfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-btrfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-btrfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-btrfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Spam-Flag: NO
X-Spam-Level: 
X-Spamd-Result: default: False [-11.80 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	MID_CONTAINS_FROM(1.00)[];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	R_MISSING_CHARSET(0.50)[];
	NEURAL_HAM_SHORT(-0.20)[-0.998];
	MIME_GOOD(-0.10)[text/plain];
	RCPT_COUNT_ONE(0.00)[1];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	ARC_NA(0.00)[];
	DKIM_SIGNED(0.00)[suse.com:s=susede1];
	DBL_BLOCKED_OPENRESOLVER(0.00)[imap1.dmz-prg2.suse.org:helo,suse.com:email];
	FROM_EQ_ENVFROM(0.00)[];
	FROM_HAS_DN(0.00)[];
	MIME_TRACE(0.00)[0:+];
	RCVD_COUNT_TWO(0.00)[2];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	TO_DN_NONE(0.00)[];
	PREVIOUSLY_DELIVERED(0.00)[linux-btrfs@vger.kernel.org];
	RCVD_TLS_ALL(0.00)[]
X-Spam-Score: -11.80

Add the fs module, which will read a btrfs filesystem. It starts with
the Error type and with reading a superblock copy of a device, and
checking it like btrfs_read_dev_super() and btrfs_check_super() do.

The compatibility check only accepts the incompat features known to the
disk module, and refuses a filesystem that is changing its fsid.

Signed-off-by: Qu Wenruo <wqu@suse.com>
---
 rust/src/fs/error.rs      |  34 ++++++
 rust/src/fs/mod.rs        |   6 +
 rust/src/fs/superblock.rs | 247 ++++++++++++++++++++++++++++++++++++++
 rust/src/lib.rs           |   4 +-
 4 files changed, 290 insertions(+), 1 deletion(-)
 create mode 100644 rust/src/fs/error.rs
 create mode 100644 rust/src/fs/mod.rs
 create mode 100644 rust/src/fs/superblock.rs

diff --git a/rust/src/fs/error.rs b/rust/src/fs/error.rs
new file mode 100644
index 000000000000..f07982e3809f
--- /dev/null
+++ b/rust/src/fs/error.rs
@@ -0,0 +1,34 @@
+use std::fmt;
+use std::io;
+use std::path::PathBuf;
+
+#[derive(Debug)]
+pub enum Error {
+    /// A device could not be opened or read.
+    Io { path: PathBuf, source: io::Error },
+    /// What was read is not what a valid btrfs has.
+    Corrupt(String),
+    /// Valid, but not supported by this implementation.
+    Incompatible(String),
+}
+
+pub type Result<T> = std::result::Result<T, Error>;
+
+impl fmt::Display for Error {
+    fn fmt(&self, f: &mut fmt::Formatter<'_>) -> fmt::Result {
+        match self {
+            Error::Io { path, source } => write!(f, "{}: {source}", path.display()),
+            Error::Corrupt(msg) => f.write_str(msg),
+            Error::Incompatible(msg) => write!(f, "unsupported: {msg}"),
+        }
+    }
+}
+
+impl std::error::Error for Error {
+    fn source(&self) -> Option<&(dyn std::error::Error + 'static)> {
+        match self {
+            Error::Io { source, .. } => Some(source),
+            Error::Corrupt(_) | Error::Incompatible(_) => None,
+        }
+    }
+}
diff --git a/rust/src/fs/mod.rs b/rust/src/fs/mod.rs
new file mode 100644
index 000000000000..d1ce29d67e56
--- /dev/null
+++ b/rust/src/fs/mod.rs
@@ -0,0 +1,6 @@
+//! Reading a btrfs filesystem, on top of [`crate::disk`].
+
+pub mod error;
+pub mod superblock;
+
+pub use error::{Error, Result};
diff --git a/rust/src/fs/superblock.rs b/rust/src/fs/superblock.rs
new file mode 100644
index 000000000000..870efaa02fd1
--- /dev/null
+++ b/rust/src/fs/superblock.rs
@@ -0,0 +1,247 @@
+//! Reading and checking the superblock, see `btrfs_read_dev_super()` and
+//! `btrfs_check_super()`.
+
+use std::fs::File;
+use std::io::ErrorKind;
+use std::os::unix::fs::FileExt;
+use std::path::Path;
+
+use crate::disk::consts::{incompat, limits, magic, super_flag};
+use crate::disk::{csum, SuperBlock};
+use zerocopy::{FromZeros, IntoBytes};
+
+use crate::fs::error::{Error, Result};
+
+fn format_csum(csum: &[u8]) -> String {
+    let mut s = String::from("0x");
+    for byte in csum {
+        s.push_str(&format!("{byte:02x}"));
+    }
+    s
+}
+
+/// Read the superblock copy at `bytenr` of a device and check it.
+pub fn read_superblock(file: &File, path: &Path, bytenr: u64) -> Result<Box<SuperBlock>> {
+    let mut sb = Box::new(SuperBlock::new_zeroed());
+    match file.read_exact_at(sb.as_mut_bytes(), bytenr) {
+        Ok(()) => {}
+        Err(e) if e.kind() == ErrorKind::UnexpectedEof => {
+            return Err(Error::Corrupt(format!(
+                "{}: no superblock at {bytenr}, the device is too small",
+                path.display()
+            )));
+        }
+        Err(source) => {
+            return Err(Error::Io {
+                path: path.to_path_buf(),
+                source,
+            });
+        }
+    }
+
+    if let Err(msg) = check_superblock(&sb, bytenr) {
+        return Err(Error::Corrupt(format!("{}: {msg}", path.display())));
+    }
+    Ok(sb)
+}
+
+/// `btrfs_check_super()`, and that the superblock is where it says it is.
+pub fn check_superblock(sb: &SuperBlock, bytenr: u64) -> std::result::Result<(), String> {
+    if sb.bytenr.get() != bytenr {
+        return Err(format!(
+            "superblock bytenr mismatch, want={bytenr}, have={}",
+            sb.bytenr.get()
+        ));
+    }
+    if sb.magic.get() != magic::BTRFS {
+        return Err("superblock magic doesn't match".to_string());
+    }
+
+    let csum_type = sb.csum_type.get();
+    let Some(info) = csum::info(csum_type) else {
+        return Err(format!("unsupported checksum algorithm {csum_type}"));
+    };
+    let Some(found) = csum::compute(csum_type, &sb.as_bytes()[limits::CSUM_SIZE..]) else {
+        return Err(format!("unsupported checksum algorithm {csum_type}"));
+    };
+    if found[..info.size] != sb.csum[..info.size] {
+        return Err(format!(
+            "superblock checksum mismatch: wanted {} found {}",
+            format_csum(&sb.csum[..info.size]),
+            format_csum(&found[..info.size])
+        ));
+    }
+
+    check_sb_members(sb)
+}
+
+/// The checks of `btrfs_check_super()` after the checksum.
+fn check_sb_members(sb: &SuperBlock) -> std::result::Result<(), String> {
+    let sectorsize = sb.sectorsize.get();
+    if !sectorsize.is_power_of_two()
+        || (sectorsize as usize) < limits::SECTORSIZE_MIN
+        || (sectorsize as usize) > limits::SECTORSIZE_MAX
+    {
+        return Err(format!("invalid sectorsize: {sectorsize}"));
+    }
+    let nodesize = sb.nodesize.get();
+    if nodesize < sectorsize
+        || !nodesize.is_multiple_of(sectorsize)
+        || (nodesize as usize) > limits::NODESIZE_MAX
+    {
+        return Err(format!("invalid nodesize: {nodesize}"));
+    }
+    for (name, bytenr) in [
+        ("tree_root", sb.root.get()),
+        ("chunk_root", sb.chunk_root.get()),
+        ("log_root", sb.log_root.get()),
+    ] {
+        // Only require the tree block to be aligned to sectorsize.
+        // As we can still have unaligned metadata chunks from convert,
+        // that is only aligned to sectorsize but not to nodesize.
+        if !bytenr.is_multiple_of(u64::from(sectorsize)) {
+            return Err(format!("{name} block unaligned: {bytenr}"));
+        }
+    }
+    if sb.bytes_used.get() < 6 * u64::from(nodesize) {
+        return Err(format!("invalid bytes_used {}", sb.bytes_used.get()));
+    }
+    let stripesize = sb.stripesize.get();
+    if stripesize != sectorsize {
+        return Err(format!("invalid stripesize {stripesize}"));
+    }
+
+    let has_metadata_uuid = sb.incompat_flags.get() & incompat::METADATA_UUID != 0;
+    if (has_metadata_uuid && sb.dev_item.fsid != sb.metadata_uuid)
+        || (!has_metadata_uuid && sb.dev_item.fsid != sb.fsid)
+    {
+        return Err("dev_item UUID does not match fsid".to_string());
+    }
+    if sb.num_devices.get() == 0 {
+        return Err(format!("invalid num_devices {}", sb.num_devices.get()));
+    }
+
+    // It must hold at least one key and one chunk
+    let array_size = sb.sys_chunk_array_size.get();
+    if (array_size as usize) > limits::SYSTEM_CHUNK_ARRAY_SIZE {
+        return Err(format!("invalid system chunk array size {}", array_size));
+    }
+    let min_array_size = size_of::<crate::disk::DiskKey>() + size_of::<crate::disk::Chunk>();
+    if (array_size as usize) < min_array_size {
+        return Err(format!(
+            "system chunk array too small {array_size} < {min_array_size}"
+        ));
+    }
+    Ok(())
+}
+
+/// Features that this implementation can not deal with, as an error.
+pub fn check_compatibility(sb: &SuperBlock) -> Result<()> {
+    if sb.flags.get() & super_flag::CHANGING_FSID != 0 {
+        return Err(Error::Incompatible(
+            "filesystem UUID change in progress".to_string(),
+        ));
+    }
+
+    let known = incompat::MIXED_BACKREF
+        | incompat::DEFAULT_SUBVOL
+        | incompat::MIXED_GROUPS
+        | incompat::COMPRESS_LZO
+        | incompat::COMPRESS_ZSTD
+        | incompat::BIG_METADATA
+        | incompat::EXTENDED_IREF
+        | incompat::RAID56
+        | incompat::SKINNY_METADATA
+        | incompat::NO_HOLES
+        | incompat::METADATA_UUID
+        | incompat::RAID1C34
+        | incompat::ZONED
+        | incompat::EXTENT_TREE_V2
+        | incompat::RAID_STRIPE_TREE
+        | incompat::ENCRYPT
+        | incompat::SIMPLE_QUOTA;
+    let unknown = sb.incompat_flags.get() & !known;
+    if unknown != 0 {
+        return Err(Error::Incompatible(format!(
+            "incompat features 0x{unknown:x}"
+        )));
+    }
+    Ok(())
+}
+
+#[cfg(test)]
+pub(crate) mod tests {
+    use super::*;
+    use crate::disk::consts::csum_type;
+    use crate::sizes::*;
+
+    /// A superblock that passes the checks, for one device and nothing else.
+    pub fn valid_superblock() -> SuperBlock {
+        let mut sb = SuperBlock::new_zeroed();
+        sb.bytenr = crate::disk::consts::SUPER_INFO_OFFSET.into();
+        sb.magic = magic::BTRFS.into();
+        sb.csum_type = csum_type::CRC32.into();
+        sb.fsid = [0x11; 16];
+        sb.dev_item.fsid = [0x11; 16];
+        sb.nodesize = (SZ_16K as u32).into();
+        sb.sectorsize = (SZ_4K as u32).into();
+        sb.stripesize = (SZ_4K as u32).into();
+        sb.total_bytes = (SZ_64M as u64).into();
+        sb.bytes_used = (SZ_1M as u64).into();
+        sb.num_devices = 1.into();
+        sb.sys_chunk_array_size =
+            ((size_of::<crate::disk::DiskKey>() + size_of::<crate::disk::Chunk>()) as u32).into();
+        update_csum(&mut sb);
+        sb
+    }
+
+    pub fn update_csum(sb: &mut SuperBlock) {
+        let csum = csum::compute(sb.csum_type.get(), &sb.as_bytes()[limits::CSUM_SIZE..]).unwrap();
+        sb.csum = csum;
+    }
+
+    const BYTENR: u64 = crate::disk::consts::SUPER_INFO_OFFSET;
+
+    #[test]
+    fn valid_superblock_passes() {
+        assert_eq!(check_superblock(&valid_superblock(), BYTENR), Ok(()));
+    }
+
+    #[test]
+    fn damaged_superblock_fails() {
+        let mut sb = valid_superblock();
+        sb.csum[0] ^= 1;
+        assert!(check_superblock(&sb, BYTENR).is_err());
+
+        let mut sb = valid_superblock();
+        sb.magic = 0.into();
+        update_csum(&mut sb);
+        assert!(check_superblock(&sb, BYTENR).is_err());
+
+        let mut sb = valid_superblock();
+        sb.nodesize = 1000.into();
+        update_csum(&mut sb);
+        assert!(check_superblock(&sb, BYTENR).is_err());
+
+        // The copy is not where it claims to be
+        assert!(check_superblock(&valid_superblock(), BYTENR + (SZ_4K as u64)).is_err());
+    }
+
+    #[test]
+    fn unknown_incompat_features_are_not_supported() {
+        let mut sb = valid_superblock();
+        assert!(check_compatibility(&sb).is_ok());
+        sb.incompat_flags = (1u64 << 40).into();
+        assert!(matches!(
+            check_compatibility(&sb),
+            Err(Error::Incompatible(_))
+        ));
+
+        let mut sb = valid_superblock();
+        sb.incompat_flags = incompat::REMAP_TREE.into();
+        assert!(matches!(
+            check_compatibility(&sb),
+            Err(Error::Incompatible(_))
+        ));
+    }
+}
diff --git a/rust/src/lib.rs b/rust/src/lib.rs
index d7c1e85fa6ae..98c90722d0fe 100644
--- a/rust/src/lib.rs
+++ b/rust/src/lib.rs
@@ -1,6 +1,8 @@
 //! Experimental Rust implementation of btrfs-progs.
 //!
-//! [`disk`] has the on-disk format. The commands are in the binary.
+//! [`disk`] has the on-disk format, and [`fs`] reads a filesystem. The commands
+//! are in the binary.
 
 pub mod disk;
+pub mod fs;
 pub mod sizes;
-- 
2.56.1

