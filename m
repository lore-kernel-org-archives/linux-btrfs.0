Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796111846;
	b=ABjHUc9GDEKK7wj6q/iK7jv5xYY0YdFecefroW8uBbz8Mnuw2UiCwFoIbT6ALxRhbGgJ
	 c1MeJ/CkkhA0D80hsa/eJ+GoeAqirpUoh9AuFb4vutxDW7RAQaLnG9PtqCBhEKFV0pCZ9
	 7d1h4h727Yd3p9N0gmkZfcCaBDLY281gYJMSCHzICanL2Nh+Ti7kzeeaigIC9umDKSey3
	 PT9xc75EYKcYZYTpoH+UNw8ACHe++dxm+MYEJGrnWxscJs4WsVXDm5bg2Rk0d7IPNYCqm
	 1hryXnuw7a8boN36sSJe9Wv7196Z4nax48rFGuOPRc0ECm9EXg9Q9+OGIbEoo/r8zcg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796111846;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:Received:
	 Received:From:To:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding:X-Rspamd-Queue-Id:
	 X-Spam-Level:X-Rspamd-Server:X-Rspamd-Action:X-Spam-Flag:
	 X-Spamd-Result:X-Spam-Score;
	bh=gyRm6YcbGV6PIkq+x3tGbO4OyMxn0EViPUPVYVWRGFQ=;
	b=pDzmwC/0n65MQ/dSFlJJ9qZ9mDnvmpnfqqe9nqPfDf0d7qxNX2UvYLnsz/V0rItrZ1b4
	 INmzuYJD1fd/nc5Nqw7lsAqFD+byFzSrFVSg/nlrQusStBqwLcT9SvBIvsayYGrQg9VSQ
	 jfoD6ewuTSQCBimut+fgJ1mFauUShPI146aJTVlmOHSaF4nxApCL9AYvrLCETwRSy9Arg
	 WF0PyCIcvkjP3p7U/bT5tyOAUFIXNRe7WsTgxNOVQWpYfOBit9ppZJZHxvfo8o+DrXcDy
	 xHLGhc6WxEKybJv0/i28xryII4yP5T9C4jsDhEGH/U1r0UYRMVyb1iPz0GFsAZhvXdQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=u6YFsg2y;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=u6YFsg2y;
	arc=none smtp.remote-ip=195.135.223.130
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD0EF606A320
	for <linux-btrfs@vger.kernel.org>; Tue,  1 Dec 2026 07:57:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DD0EF606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=u6YFsg2y;
	dkim=pass (1024-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=u6YFsg2y
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org [IPv6:2a07:de40:b281:104:10:150:64:97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id 309E9223B1
	for <linux-btrfs@vger.kernel.org>; Tue,  1 Dec 2026 07:57:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=susede1;
	t=1796111843; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=gyRm6YcbGV6PIkq+x3tGbO4OyMxn0EViPUPVYVWRGFQ=;
	b=u6YFsg2yZvzyAX7+VuDfkVGGmzf94OJbhgoGezdy9cQ+mh7flOPeLpk2zAF4qsvH0Gad7o
	b8c2Ja9bR6dVOKJJb25H5qu5QVrY6+6kzWqW5+4VRqNgHQi9NAwML1RRz3B3rlLf2MA1C8
	pLE56qgq4Fw5X51R+8fxQy1cUr7A84E=
Authentication-Results: smtp-out1.suse.de;
	dkim=pass header.d=suse.com header.s=susede1 header.b=u6YFsg2y
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=susede1;
	t=1796111843; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=gyRm6YcbGV6PIkq+x3tGbO4OyMxn0EViPUPVYVWRGFQ=;
	b=u6YFsg2yZvzyAX7+VuDfkVGGmzf94OJbhgoGezdy9cQ+mh7flOPeLpk2zAF4qsvH0Gad7o
	b8c2Ja9bR6dVOKJJb25H5qu5QVrY6+6kzWqW5+4VRqNgHQi9NAwML1RRz3B3rlLf2MA1C8
	pLE56qgq4Fw5X51R+8fxQy1cUr7A84E=
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 132B4134E9
	for <linux-btrfs@vger.kernel.org>; Tue,  1 Dec 2026 07:57:21 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id WbkGJ9h9DmsnMgAAD6G6ig:T6
	(envelope-from <wqu@suse.com>)
	for <linux-btrfs@vger.kernel.org>; Tue, 01 Dec 2026 07:57:21 +0000
From: Qu Wenruo <wqu@suse.com>
To: linux-btrfs@vger.kernel.org
Subject: [PATCH 05/15] btrfs-progs: rust: fs: add Fs::open()
Date: Tue,  1 Dec 2026 18:26:40 +1030
Message-ID: <f928252ba321914b14305f81010abf94c426fdda.1796111695.git.wqu@suse.com>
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
X-Rspamd-Queue-Id: 309E9223B1
X-Spam-Level: 
X-Rspamd-Server: rspamd2.dmz-prg2.suse.org
X-Rspamd-Action: no action
X-Spam-Flag: NO
X-Spamd-Result: default: False [-12.01 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	MID_CONTAINS_FROM(1.00)[];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	R_MISSING_CHARSET(0.50)[];
	R_DKIM_ALLOW(-0.20)[suse.com:s=susede1];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_GOOD(-0.10)[text/plain];
	MX_GOOD(-0.01)[];
	FROM_HAS_DN(0.00)[];
	PREVIOUSLY_DELIVERED(0.00)[linux-btrfs@vger.kernel.org];
	DKIM_SIGNED(0.00)[suse.com:s=susede1];
	RBL_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:104:10:150:64:97:from];
	ARC_NA(0.00)[];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	RCPT_COUNT_ONE(0.00)[1];
	DNSWL_BLOCKED(0.00)[2a07:de40:b281:104:10:150:64:97:from,2a07:de40:b281:106:10:150:64:167:received];
	FROM_EQ_ENVFROM(0.00)[];
	RCVD_TLS_ALL(0.00)[];
	TO_DN_NONE(0.00)[];
	RECEIVED_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:106:10:150:64:167:received];
	RCVD_COUNT_TWO(0.00)[2];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	DKIM_TRACE(0.00)[suse.com:+];
	MIME_TRACE(0.00)[0:+];
	DBL_BLOCKED_OPENRESOLVER(0.00)[suse.com:dkim,suse.com:email,imap1.dmz-prg2.suse.org:rdns,imap1.dmz-prg2.suse.org:helo]
X-Spam-Score: -12.01

Add Fs and Fs::open(), the Rust version of open_ctree(). "ctree" is the
name of the btree code, while the function opens a filesystem, so it is
named after that.

It opens the devices, reads the superblock and the system chunk array,
and then the chunk tree. The mapping of the logical addresses is in
chunk.rs, for all the profiles. RAID5 and RAID6 can only read the data
stripes, there is no reconstruction.

read_tree_block() reads from the first copy that is good, which has a
valid checksum, bytenr, fsid, level and generation.

The other trees, the block groups, zoned devices and the recovery from
the other superblock copies are not handled yet.

Signed-off-by: Qu Wenruo <wqu@suse.com>
---
 rust/src/disk/btrfs_tree.rs |   4 +-
 rust/src/fs/device.rs       |  50 ++++
 rust/src/fs/error.rs        |   5 +-
 rust/src/fs/mod.rs          | 341 +++++++++++++++++++++++++
 rust/src/fs/superblock.rs   |   6 +-
 rust/src/fs/tree_block.rs   | 135 ++++++++++
 rust/src/fs/volumes.rs      | 497 ++++++++++++++++++++++++++++++++++++
 rust/src/sizes.rs           |   1 +
 8 files changed, 1034 insertions(+), 5 deletions(-)
 create mode 100644 rust/src/fs/device.rs
 create mode 100644 rust/src/fs/tree_block.rs
 create mode 100644 rust/src/fs/volumes.rs

diff --git a/rust/src/disk/btrfs_tree.rs b/rust/src/disk/btrfs_tree.rs
index 66f755348850..eebb61c662f1 100644
--- a/rust/src/disk/btrfs_tree.rs
+++ b/rust/src/disk/btrfs_tree.rs
@@ -671,12 +671,12 @@ impl DiskBalanceArgs {
 
 /// The item type of a key. A newtype rather than an enum so that unknown
 /// values are preserved.
-#[derive(Clone, Copy, PartialEq, Eq, PartialOrd, Ord, Hash, Debug)]
+#[derive(Clone, Copy, PartialEq, Eq, PartialOrd, Ord, Hash, Debug, Default)]
 pub struct KeyType(pub u8);
 
 /// CPU-side key (`btrfs_key`). Fields are in tree order, so the derived `Ord`
 /// is the key comparison.
-#[derive(Clone, Copy, PartialEq, Eq, PartialOrd, Ord, Hash, Debug)]
+#[derive(Clone, Copy, PartialEq, Eq, PartialOrd, Ord, Hash, Debug, Default)]
 pub struct Key {
     pub objectid: u64,
     pub r#type: KeyType,
diff --git a/rust/src/fs/device.rs b/rust/src/fs/device.rs
new file mode 100644
index 000000000000..40d617e22cb3
--- /dev/null
+++ b/rust/src/fs/device.rs
@@ -0,0 +1,50 @@
+//! The devices of a filesystem.
+
+use std::fs::File;
+use std::os::unix::fs::FileExt;
+use std::path::{Path, PathBuf};
+
+use crate::disk::SuperBlock;
+
+use crate::fs::error::{Error, Result};
+use crate::fs::superblock::read_superblock;
+
+pub struct Device {
+    pub devid: u64,
+    pub path: PathBuf,
+    file: File,
+}
+
+impl Device {
+    pub fn read_at(&self, buf: &mut [u8], offset: u64) -> Result<()> {
+        if let Err(source) = self.file.read_exact_at(buf, offset) {
+            return Err(Error::Io {
+                path: self.path.clone(),
+                source,
+            });
+        }
+        Ok(())
+    }
+}
+
+/// Open a device and read the superblock at `sb_bytenr` of it. The device id
+/// is the one in the superblock.
+pub fn open_device(path: &Path, sb_bytenr: u64) -> Result<(Device, Box<SuperBlock>)> {
+    let file = match File::open(path) {
+        Ok(file) => file,
+        Err(source) => {
+            return Err(Error::Io {
+                path: path.to_path_buf(),
+                source,
+            });
+        }
+    };
+    let sb = read_superblock(&file, path, sb_bytenr)?;
+
+    let device = Device {
+        devid: sb.dev_item.devid.get(),
+        path: path.to_path_buf(),
+        file,
+    };
+    Ok((device, sb))
+}
diff --git a/rust/src/fs/error.rs b/rust/src/fs/error.rs
index f07982e3809f..f54bd9199fa6 100644
--- a/rust/src/fs/error.rs
+++ b/rust/src/fs/error.rs
@@ -6,6 +6,8 @@ use std::path::PathBuf;
 pub enum Error {
     /// A device could not be opened or read.
     Io { path: PathBuf, source: io::Error },
+    /// The device with this id is not one of the opened devices.
+    DeviceMissing(u64),
     /// What was read is not what a valid btrfs has.
     Corrupt(String),
     /// Valid, but not supported by this implementation.
@@ -18,6 +20,7 @@ impl fmt::Display for Error {
     fn fmt(&self, f: &mut fmt::Formatter<'_>) -> fmt::Result {
         match self {
             Error::Io { path, source } => write!(f, "{}: {source}", path.display()),
+            Error::DeviceMissing(devid) => write!(f, "device {devid} is missing"),
             Error::Corrupt(msg) => f.write_str(msg),
             Error::Incompatible(msg) => write!(f, "unsupported: {msg}"),
         }
@@ -28,7 +31,7 @@ impl std::error::Error for Error {
     fn source(&self) -> Option<&(dyn std::error::Error + 'static)> {
         match self {
             Error::Io { source, .. } => Some(source),
-            Error::Corrupt(_) | Error::Incompatible(_) => None,
+            Error::DeviceMissing(_) | Error::Corrupt(_) | Error::Incompatible(_) => None,
         }
     }
 }
diff --git a/rust/src/fs/mod.rs b/rust/src/fs/mod.rs
index d1ce29d67e56..e9843348b8b8 100644
--- a/rust/src/fs/mod.rs
+++ b/rust/src/fs/mod.rs
@@ -1,6 +1,347 @@
 //! Reading a btrfs filesystem, on top of [`crate::disk`].
+//!
+//! [`Fs::open()`] is what `open_ctree()` is in the C code.
 
+pub mod device;
 pub mod error;
 pub mod superblock;
+pub mod tree_block;
+pub mod volumes;
 
 pub use error::{Error, Result};
+
+use std::path::Path;
+
+use crate::disk::block::{self, item_data, View};
+use crate::disk::consts::{incompat, objectid, super_offset};
+use crate::disk::{Key, KeyType, SuperBlock};
+
+use crate::fs::device::{open_device, Device};
+use crate::fs::superblock::check_compatibility;
+use crate::fs::tree_block::{read_tree_block, Check};
+use crate::fs::volumes::{parse_chunk, read_sys_array, ChunkMap};
+
+/// The root of a tree (mirrors C `struct btrfs_root`).
+#[derive(Debug, Clone, Copy, PartialEq, Eq, Default)]
+pub struct Root {
+    pub key: Key,
+    pub bytenr: u64,
+    pub level: u8,
+    pub generation: u64,
+}
+
+/// An opened filesystem, with its devices, the mapping of the logical
+/// addresses, and the superblock.
+pub struct Fs {
+    pub superblock: Box<SuperBlock>,
+    pub devices: Vec<Device>,
+    pub chunks: ChunkMap,
+    pub sectorsize: u32,
+    pub nodesize: u32,
+    pub csum_type: u16,
+    pub csum_size: usize,
+    /// The fsid in the header of the tree blocks, which is the metadata uuid
+    /// if the filesystem has one.
+    pub metadata_fsid: [u8; 16],
+    pub tree_root: Root,
+    pub chunk_root: Root,
+}
+
+impl Fs {
+    /// Open the filesystem of `device`, with the primary superblock of it.
+    pub fn open(device: &Path) -> Result<Fs> {
+        let sb_bytenr = super_offset(0);
+        let (first, superblock) = open_device(device, sb_bytenr)?;
+        check_compatibility(&superblock)?;
+
+        let devices = vec![first];
+
+        let sectorsize = superblock.sectorsize.get();
+        let csum_type = superblock.csum_type.get();
+        let csum_size = crate::disk::csum::info(csum_type).map_or(0, |info| info.size);
+        let metadata_fsid = if superblock.incompat_flags.get() & incompat::METADATA_UUID != 0 {
+            superblock.metadata_uuid
+        } else {
+            superblock.fsid
+        };
+        let mixed = superblock.incompat_flags.get() & incompat::MIXED_GROUPS != 0;
+
+        let chunks = read_sys_array(&superblock, sectorsize, mixed)?;
+        let tree_root = Root {
+            key: Key {
+                objectid: objectid::ROOT_TREE,
+                r#type: KeyType::ROOT_ITEM,
+                offset: 0,
+            },
+            bytenr: superblock.root.get(),
+            level: superblock.root_level,
+            generation: superblock.generation.get(),
+        };
+        let chunk_root = Root {
+            key: Key {
+                objectid: objectid::CHUNK_TREE,
+                r#type: KeyType::ROOT_ITEM,
+                offset: 0,
+            },
+            bytenr: superblock.chunk_root.get(),
+            level: superblock.chunk_root_level,
+            generation: superblock.chunk_root_generation.get(),
+        };
+
+        let mut fs = Fs {
+            nodesize: superblock.nodesize.get(),
+            superblock,
+            devices,
+            chunks,
+            sectorsize,
+            csum_type,
+            csum_size,
+            metadata_fsid,
+            tree_root,
+            chunk_root,
+        };
+        read_chunk_tree(&mut fs, mixed)?;
+        Ok(fs)
+    }
+
+    pub fn device(&self, devid: u64) -> Option<&Device> {
+        self.devices.iter().find(|device| device.devid == devid)
+    }
+}
+
+/// Read every chunk item of the tree at `bytenr`, and insert it into `fs.chunks`.
+/// For now we do not have a good way to search tree, so here we go through all
+/// items in the chunk tree.
+fn collect_chunks(fs: &mut Fs, bytenr: u64, check: &Check, mixed: bool) -> Result<()> {
+    let buf = read_tree_block(fs, bytenr, check)?;
+
+    let view = match block::parse_block(&buf) {
+        Ok(view) => view,
+        Err(e) => return Err(Error::Corrupt(format!("bad tree block {bytenr}, {e}"))),
+    };
+    match view {
+        View::Leaf {
+            items: leaf_items,
+            data,
+            ..
+        } => {
+            for item in leaf_items {
+                let key = Key::from(&item.key);
+                if key.objectid == objectid::FIRST_CHUNK_TREE && key.r#type == KeyType::CHUNK_ITEM {
+                    let data = match item_data(data, item) {
+                        Ok(data) => data,
+                        Err(e) => {
+                            return Err(Error::Corrupt(format!("bad tree block {bytenr}, {e}")));
+                        }
+                    };
+                    let entry = parse_chunk(key.offset, data, fs.sectorsize, mixed)?;
+                    fs.chunks.insert(entry);
+                }
+            }
+        }
+        View::Node { header, ptrs } => {
+            // The level is checked by `read_tree_block()`, so it goes down
+            // to the leaves
+            for ptr in ptrs {
+                let child = Check {
+                    level: Some(header.level - 1),
+                    generation: Some(ptr.generation.get()),
+                };
+                collect_chunks(fs, ptr.blockptr.get(), &child, mixed)?;
+            }
+        }
+    }
+    Ok(())
+}
+
+/// Add the chunks of the chunk tree to the ones of the superblock, see
+/// `btrfs_read_chunk_tree()`.
+fn read_chunk_tree(fs: &mut Fs, mixed: bool) -> Result<()> {
+    let root = fs.chunk_root;
+    let check = Check {
+        level: Some(root.level),
+        generation: Some(root.generation),
+    };
+    if let Err(e) = collect_chunks(fs, root.bytenr, &check, mixed) {
+        return Err(Error::Corrupt(format!("cannot read the chunk tree: {e}")));
+    }
+    Ok(())
+}
+
+#[cfg(test)]
+mod tests {
+    use super::*;
+    use crate::disk::consts::{block_group, csum_type, limits};
+    use crate::disk::{csum, Chunk, DiskKey, Header, Item, Stripe};
+    use crate::fs::superblock::tests::{update_csum, valid_superblock};
+    use crate::sizes::*;
+    use std::path::PathBuf;
+    use zerocopy::{FromZeros, IntoBytes};
+
+    const SYSTEM_START: u64 = 0x100000;
+    const CHUNK_ROOT: u64 = 0x110000;
+    const DATA_START: u64 = 0x200000;
+    const NODESIZE: usize = SZ_16K;
+    const HEADER_SIZE: usize = size_of::<Header>();
+
+    /// A chunk of 1MiB, which is on the device at the same address.
+    fn chunk_item(flags: u64, start: u64) -> Vec<u8> {
+        let mut chunk = Chunk::new_zeroed();
+        chunk.length = (SZ_1M as u64).into();
+        chunk.stripe_len = (SZ_64K as u64).into();
+        chunk.r#type = flags.into();
+        chunk.sector_size = (SZ_4K as u32).into();
+        chunk.num_stripes = 1.into();
+        chunk.sub_stripes = 1.into();
+
+        let mut stripe = Stripe::new_zeroed();
+        stripe.devid = 1.into();
+        stripe.offset = start.into();
+        [chunk.as_bytes(), stripe.as_bytes()].concat()
+    }
+
+    fn chunk_key(start: u64) -> DiskKey {
+        DiskKey {
+            objectid: objectid::FIRST_CHUNK_TREE.into(),
+            r#type: KeyType::CHUNK_ITEM.0,
+            offset: start.into(),
+        }
+    }
+
+    /// The chunk tree: a leaf with the system chunk and a data chunk.
+    fn chunk_tree_leaf() -> Vec<u8> {
+        let chunks = [
+            (SYSTEM_START, chunk_item(block_group::SYSTEM, SYSTEM_START)),
+            (DATA_START, chunk_item(block_group::DATA, DATA_START)),
+        ];
+
+        let mut header = Header::new_zeroed();
+        header.bytenr = CHUNK_ROOT.into();
+        header.fsid = [0x11; 16];
+        header.generation = 5.into();
+        header.owner = objectid::CHUNK_TREE.into();
+        header.nritems = (chunks.len() as u32).into();
+
+        let mut buf = vec![0u8; NODESIZE];
+        buf[..HEADER_SIZE].copy_from_slice(header.as_bytes());
+        let mut data_end = NODESIZE - HEADER_SIZE;
+        for (i, (start, data)) in chunks.iter().enumerate() {
+            data_end -= data.len();
+            let item = Item {
+                key: chunk_key(*start),
+                offset: (data_end as u32).into(),
+                size: (data.len() as u32).into(),
+            };
+            let at = HEADER_SIZE + i * size_of::<Item>();
+            buf[at..at + size_of::<Item>()].copy_from_slice(item.as_bytes());
+            buf[HEADER_SIZE + data_end..][..data.len()].copy_from_slice(data);
+        }
+        let csum = csum::compute(csum_type::CRC32, &buf[limits::CSUM_SIZE..]).unwrap();
+        buf[..limits::CSUM_SIZE].copy_from_slice(&csum);
+        buf
+    }
+
+    /// A device of 3MiB with a chunk tree, and the superblock with the system
+    /// chunk in its array.
+    fn device_image() -> Vec<u8> {
+        let mut sb = valid_superblock();
+        sb.chunk_root = CHUNK_ROOT.into();
+        sb.chunk_root_generation = 5.into();
+        sb.root = 0x120000.into();
+        sb.generation = 6.into();
+        sb.dev_item.devid = 1.into();
+
+        let array = [
+            chunk_key(SYSTEM_START).as_bytes(),
+            &chunk_item(block_group::SYSTEM, SYSTEM_START),
+        ]
+        .concat();
+        assert_eq!(array.len(), sb.sys_chunk_array_size.get() as usize);
+        sb.sys_chunk_array[..array.len()].copy_from_slice(&array);
+        update_csum(&mut sb);
+
+        let mut image = vec![0u8; 3 * SZ_1M];
+        image[super_offset(0) as usize..][..SZ_4K].copy_from_slice(sb.as_bytes());
+        image[CHUNK_ROOT as usize..][..NODESIZE].copy_from_slice(&chunk_tree_leaf());
+        image
+    }
+
+    struct TestDevice(PathBuf);
+
+    impl TestDevice {
+        fn new(name: &str, image: &[u8]) -> TestDevice {
+            let path =
+                std::env::temp_dir().join(format!("btrfs-fs-{}-{name}.img", std::process::id()));
+            std::fs::write(&path, image).unwrap();
+            TestDevice(path)
+        }
+    }
+
+    impl Drop for TestDevice {
+        fn drop(&mut self) {
+            let _ = std::fs::remove_file(&self.0);
+        }
+    }
+
+    #[test]
+    fn open_reads_the_chunk_tree() {
+        let device = TestDevice::new("open", &device_image());
+        let fs = Fs::open(&device.0).unwrap();
+
+        assert_eq!(fs.chunks.len(), 2);
+        assert_eq!(
+            fs.chunks.lookup(SYSTEM_START).unwrap().flags,
+            block_group::SYSTEM
+        );
+        assert_eq!(
+            fs.chunks.lookup(DATA_START + (SZ_4K as u64)).unwrap().flags,
+            block_group::DATA
+        );
+        assert!(fs.chunks.lookup(DATA_START + (SZ_1M as u64)).is_none());
+        assert_eq!(fs.tree_root.generation, 6);
+        assert_eq!(fs.chunk_root.bytenr, CHUNK_ROOT);
+    }
+
+    #[test]
+    fn tree_blocks_are_checked() {
+        let device = TestDevice::new("check", &device_image());
+        let fs = Fs::open(&device.0).unwrap();
+
+        let good = Check {
+            level: Some(0),
+            generation: Some(5),
+        };
+        assert_eq!(
+            read_tree_block(&fs, CHUNK_ROOT, &good).unwrap().len(),
+            NODESIZE
+        );
+        assert!(read_tree_block(&fs, CHUNK_ROOT, &Check::default()).is_ok());
+
+        let wrong_generation = Check {
+            generation: Some(4),
+            ..good
+        };
+        assert!(read_tree_block(&fs, CHUNK_ROOT, &wrong_generation).is_err());
+        let wrong_level = Check {
+            level: Some(1),
+            ..good
+        };
+        assert!(read_tree_block(&fs, CHUNK_ROOT, &wrong_level).is_err());
+
+        // Not aligned, not in a chunk, and not a tree block
+        assert!(read_tree_block(&fs, CHUNK_ROOT + 1, &good).is_err());
+        assert!(read_tree_block(&fs, 0x500000, &good).is_err());
+        assert!(read_tree_block(&fs, DATA_START, &good).is_err());
+    }
+
+    #[test]
+    fn damaged_chunk_tree_fails_to_open() {
+        let mut image = device_image();
+        image[CHUNK_ROOT as usize + 100] ^= 1;
+        let device = TestDevice::new("damaged", &image);
+        assert!(matches!(
+            Fs::open(&device.0),
+            Err(Error::Corrupt(msg)) if msg.contains("checksum verify failed")
+        ));
+    }
+}
diff --git a/rust/src/fs/superblock.rs b/rust/src/fs/superblock.rs
index 870efaa02fd1..6462e91f7bb3 100644
--- a/rust/src/fs/superblock.rs
+++ b/rust/src/fs/superblock.rs
@@ -189,8 +189,10 @@ pub(crate) mod tests {
         sb.total_bytes = (SZ_64M as u64).into();
         sb.bytes_used = (SZ_1M as u64).into();
         sb.num_devices = 1.into();
-        sb.sys_chunk_array_size =
-            ((size_of::<crate::disk::DiskKey>() + size_of::<crate::disk::Chunk>()) as u32).into();
+        sb.sys_chunk_array_size = ((size_of::<crate::disk::DiskKey>()
+            + size_of::<crate::disk::Chunk>()
+            + size_of::<crate::disk::Stripe>()) as u32)
+            .into();
         update_csum(&mut sb);
         sb
     }
diff --git a/rust/src/fs/tree_block.rs b/rust/src/fs/tree_block.rs
new file mode 100644
index 000000000000..f8cd49282221
--- /dev/null
+++ b/rust/src/fs/tree_block.rs
@@ -0,0 +1,135 @@
+//! Reading tree blocks, see `read_tree_block()`.
+
+use crate::disk::block::{self, header};
+use crate::disk::consts::limits;
+use crate::disk::csum;
+
+use crate::fs::error::{Error, Result};
+use crate::fs::volumes::{map_read, num_copies, ChunkEntry};
+use crate::fs::Fs;
+
+/// What the parent of a tree block, or the superblock, says about it.
+#[derive(Debug, Clone, Copy, Default)]
+pub struct Check {
+    pub level: Option<u8>,
+    pub generation: Option<u64>,
+}
+
+fn format_csum(csum: &[u8]) -> String {
+    let mut s = String::from("0x");
+    for byte in csum {
+        s.push_str(&format!("{byte:02x}"));
+    }
+    s
+}
+
+fn bad_block(bytenr: u64, msg: impl std::fmt::Display) -> Error {
+    Error::Corrupt(format!("bad tree block {bytenr}, {msg}"))
+}
+
+/// The checksum, `check_tree_block()` and the checks of the parent.
+fn check_tree_block(fs: &Fs, buf: &[u8], bytenr: u64, check: &Check) -> Result<()> {
+    let found = csum::compute(fs.csum_type, &buf[limits::CSUM_SIZE..])
+        .ok_or_else(|| Error::Incompatible(format!("checksum algorithm {}", fs.csum_type)))?;
+    if found[..fs.csum_size] != buf[..fs.csum_size] {
+        return Err(Error::Corrupt(format!(
+            "checksum verify failed on {bytenr} wanted {} found {}",
+            format_csum(&buf[..fs.csum_size]),
+            format_csum(&found[..fs.csum_size])
+        )));
+    }
+
+    let view = match block::parse_block(buf) {
+        Ok(view) => view,
+        Err(e) => return Err(bad_block(bytenr, e)),
+    };
+    let header = header(&view);
+    if header.bytenr.get() != bytenr {
+        return Err(bad_block(
+            bytenr,
+            format!(
+                "bytenr mismatch, want={bytenr}, have={}",
+                header.bytenr.get()
+            ),
+        ));
+    }
+    if header.fsid != fs.metadata_fsid {
+        return Err(bad_block(bytenr, "fsid mismatch"));
+    }
+    if usize::from(header.level) >= limits::MAX_LEVEL {
+        return Err(bad_block(
+            bytenr,
+            format!("bad level, {} > {}", header.level, limits::MAX_LEVEL),
+        ));
+    }
+    if let Some(level) = check.level {
+        if header.level != level {
+            return Err(bad_block(
+                bytenr,
+                format!("level mismatch, want={level}, have={}", header.level),
+            ));
+        }
+    }
+    if let Some(generation) = check.generation {
+        if header.generation.get() != generation {
+            return Err(Error::Corrupt(format!(
+                "parent transid verify failed on {bytenr} wanted {generation} found {}",
+                header.generation.get()
+            )));
+        }
+    }
+    Ok(())
+}
+
+fn read_mirror(
+    fs: &Fs,
+    entry: &ChunkEntry,
+    bytenr: u64,
+    mirror: usize,
+    check: &Check,
+) -> Result<Vec<u8>> {
+    let nodesize = fs.nodesize as usize;
+    let Some(mapping) = map_read(entry, bytenr, mirror) else {
+        return Err(Error::Incompatible(format!(
+            "no way to read the tree block {bytenr}, mirror {mirror}"
+        )));
+    };
+    if mapping.len < nodesize as u64 {
+        return Err(bad_block(bytenr, "it crosses a stripe boundary"));
+    }
+    let Some(device) = fs.device(mapping.devid) else {
+        return Err(Error::DeviceMissing(mapping.devid));
+    };
+
+    let mut buf = vec![0u8; nodesize];
+    device.read_at(&mut buf, mapping.physical)?;
+    check_tree_block(fs, &buf, bytenr, check)?;
+    Ok(buf)
+}
+
+/// Read the tree block at the logical address `bytenr`, from the first copy
+/// that is good.
+pub fn read_tree_block(fs: &Fs, bytenr: u64, check: &Check) -> Result<Vec<u8>> {
+    let sectorsize = u64::from(fs.sectorsize);
+    if bytenr < sectorsize || !bytenr.is_multiple_of(sectorsize) {
+        return Err(Error::Corrupt(format!(
+            "tree block bytenr {bytenr} is not aligned to sectorsize {sectorsize}"
+        )));
+    }
+    let Some(entry) = fs.chunks.lookup(bytenr) else {
+        return Err(Error::Corrupt(format!(
+            "no chunk maps the tree block {bytenr}"
+        )));
+    };
+
+    // There is at least one copy
+    let copies = num_copies(entry);
+    let mut mirror = 0;
+    loop {
+        match read_mirror(fs, entry, bytenr, mirror, check) {
+            Ok(buf) => return Ok(buf),
+            Err(e) if mirror + 1 >= copies => return Err(e),
+            Err(_) => mirror += 1,
+        }
+    }
+}
diff --git a/rust/src/fs/volumes.rs b/rust/src/fs/volumes.rs
new file mode 100644
index 000000000000..85b1c9c88156
--- /dev/null
+++ b/rust/src/fs/volumes.rs
@@ -0,0 +1,497 @@
+//! The mapping of logical addresses to the devices, see `volumes.c`.
+
+use std::collections::BTreeMap;
+
+use crate::disk::consts::{block_group, objectid};
+use crate::disk::{Chunk, DiskKey, KeyType, Stripe, SuperBlock};
+use crate::sizes::*;
+use zerocopy::FromBytes;
+
+use crate::fs::error::{Error, Result};
+
+const STRIPE_LEN: u64 = SZ_64K as u64;
+
+pub struct StripeLoc {
+    pub devid: u64,
+    pub physical: u64,
+}
+
+/// A chunk, what `struct map_lookup` is in the C code.
+pub struct ChunkEntry {
+    /// The logical address
+    pub start: u64,
+    pub length: u64,
+    /// The type and the profile, `btrfs_chunk.type`
+    pub flags: u64,
+    pub stripe_len: u64,
+    pub sub_stripes: usize,
+    pub stripes: Vec<StripeLoc>,
+}
+
+/// Where a range of a chunk is stored.
+#[derive(Debug, PartialEq, Eq)]
+pub struct Mapping {
+    pub devid: u64,
+    pub physical: u64,
+    /// How many bytes from here are contiguous on the device.
+    pub len: u64,
+}
+
+#[derive(Default)]
+pub struct ChunkMap {
+    entries: BTreeMap<u64, ChunkEntry>,
+}
+
+impl ChunkMap {
+    /// Add a chunk, unless a chunk starts at the same address already.
+    pub fn insert(&mut self, entry: ChunkEntry) {
+        self.entries.entry(entry.start).or_insert(entry);
+    }
+
+    /// The chunk that has the logical address.
+    pub fn lookup(&self, logical: u64) -> Option<&ChunkEntry> {
+        let (_, entry) = self.entries.range(..=logical).next_back()?;
+        (logical - entry.start < entry.length).then_some(entry)
+    }
+
+    pub fn len(&self) -> usize {
+        self.entries.len()
+    }
+
+    pub fn is_empty(&self) -> bool {
+        self.entries.is_empty()
+    }
+
+    pub fn iter(&self) -> impl Iterator<Item = &ChunkEntry> {
+        self.entries.values()
+    }
+}
+
+fn nr_parity(flags: u64) -> usize {
+    if flags & block_group::RAID6 != 0 {
+        2
+    } else if flags & block_group::RAID5 != 0 {
+        1
+    } else {
+        0
+    }
+}
+
+/// How many copies of the data there are, so how many mirrors can be read.
+pub fn num_copies(entry: &ChunkEntry) -> usize {
+    match entry.flags & block_group::PROFILE_MASK {
+        block_group::RAID1C4 => 4,
+        block_group::RAID1C3 => 3,
+        block_group::RAID1 | block_group::DUP | block_group::RAID10 => 2,
+        // RAID56 rebuild from the parity is not supported.
+        _ => 1,
+    }
+}
+
+/// Read version of `btrfs_map_block()`.
+///
+/// Note that, mirror 0 no longer means auto-select. Mirror 0 really means
+/// the first mirror.
+pub fn map_read(entry: &ChunkEntry, logical: u64, mirror: usize) -> Option<Mapping> {
+    if mirror >= num_copies(entry) {
+        return None;
+    }
+    let num_stripes = entry.stripes.len() as u64;
+    let offset = logical.checked_sub(entry.start)?;
+    if num_stripes == 0 || offset >= entry.length {
+        return None;
+    }
+
+    let mut stripe_nr = offset / entry.stripe_len;
+    let stripe_offset = offset % entry.stripe_len;
+    let flags = entry.flags;
+
+    let stripe_index: usize;
+    if flags & block_group::RAID1_MASK != 0 || flags & block_group::DUP != 0 {
+        stripe_index = mirror;
+    } else if flags & block_group::RAID10 != 0 {
+        let factor = num_stripes / entry.sub_stripes as u64;
+        stripe_index = (stripe_nr % factor) as usize * entry.sub_stripes + mirror;
+        stripe_nr /= factor;
+    } else if flags & block_group::RAID56_MASK != 0 {
+        let nr_data = num_stripes - nr_parity(flags) as u64;
+        let index = stripe_nr % nr_data;
+        stripe_nr /= nr_data;
+        // The parity is spread over the devices
+        stripe_index = ((stripe_nr + index) % num_stripes) as usize;
+    } else {
+        // Single and RAID0
+        stripe_index = (stripe_nr % num_stripes) as usize;
+        stripe_nr /= num_stripes;
+    }
+
+    let stripe = entry.stripes.get(stripe_index)?;
+    Some(Mapping {
+        devid: stripe.devid,
+        physical: stripe.physical + stripe_nr * entry.stripe_len + stripe_offset,
+        len: entry.stripe_len - stripe_offset,
+    })
+}
+
+/// `btrfs_chunk_item_size()`
+pub fn chunk_item_size(num_stripes: usize) -> usize {
+    size_of::<Chunk>() + size_of::<Stripe>() * num_stripes
+}
+
+/// The profile of a chunk: the number of copies and of parity stripes, and if
+/// `num_stripes` and `sub_stripes` are valid for it.
+fn profile_is_valid(flags: u64, num_stripes: u16, sub_stripes: u16) -> bool {
+    match flags & block_group::PROFILE_MASK {
+        block_group::RAID0 => true,
+        block_group::RAID10 => sub_stripes == 2,
+        block_group::RAID1 => num_stripes == 2,
+        block_group::RAID1C3 => num_stripes == 3,
+        block_group::RAID1C4 => num_stripes == 4,
+        block_group::RAID5 => num_stripes >= 2,
+        block_group::RAID6 => num_stripes >= 3,
+        block_group::DUP => num_stripes == 2,
+        _ => num_stripes == 1,
+    }
+}
+
+/// `btrfs_check_chunk_valid()`
+fn check_chunk(
+    chunk: &Chunk,
+    logical: u64,
+    sectorsize: u32,
+    mixed: bool,
+) -> std::result::Result<(), String> {
+    let length = chunk.length.get();
+    let stripe_len = chunk.stripe_len.get();
+    let num_stripes = chunk.num_stripes.get();
+    let sub_stripes = chunk.sub_stripes.get();
+    let flags = chunk.r#type.get();
+    let profile = flags & block_group::PROFILE_MASK;
+    let sectorsize = u64::from(sectorsize);
+
+    let ncopies = match profile {
+        block_group::RAID1C4 => 4,
+        block_group::RAID1C3 => 3,
+        block_group::RAID1 | block_group::DUP | block_group::RAID10 | block_group::RAID5 => 2,
+        block_group::RAID6 => 3,
+        _ => 1,
+    };
+    let nparity = nr_parity(flags);
+
+    if num_stripes == 0 {
+        return Err(format!("invalid chunk num_stripes, have {num_stripes}"));
+    }
+    if usize::from(num_stripes) < ncopies {
+        return Err(format!(
+            "invalid chunk num_stripes < ncopies, have {num_stripes} < {ncopies}"
+        ));
+    }
+    if nparity != 0 && usize::from(num_stripes) == nparity {
+        return Err(format!(
+            "invalid chunk num_stripes == nparity, have {num_stripes} == {nparity}"
+        ));
+    }
+    if !logical.is_multiple_of(sectorsize) {
+        return Err(format!(
+            "invalid chunk logical, have {logical} should aligned to {sectorsize}"
+        ));
+    }
+    if u64::from(chunk.sector_size.get()) != sectorsize {
+        return Err(format!(
+            "invalid chunk sectorsize, have {} expect {sectorsize}",
+            chunk.sector_size.get()
+        ));
+    }
+    if length == 0 || !length.is_multiple_of(sectorsize) {
+        return Err(format!("invalid chunk length, have {length}"));
+    }
+    if logical.checked_add(length).is_none() {
+        return Err(format!(
+            "invalid chunk logical start and length, have logical start {logical} length {length}"
+        ));
+    }
+    if stripe_len != STRIPE_LEN {
+        return Err(format!("invalid chunk stripe length: {stripe_len}"));
+    }
+    if length >= u64::from(u32::MAX) * STRIPE_LEN {
+        return Err(format!("chunk length too large: have {length}"));
+    }
+    let known = block_group::TYPE_MASK | block_group::PROFILE_MASK;
+    if flags & !known != 0 {
+        return Err(format!("unrecognized chunk type: 0x{:x}", flags & !known));
+    }
+    if profile.count_ones() > 1 {
+        return Err(format!(
+            "invalid chunk profile flag: 0x{profile:x}, expect 0 or 1 bit set"
+        ));
+    }
+    if flags & block_group::TYPE_MASK == 0 {
+        return Err(format!(
+            "missing chunk type flag, have 0x{flags:x} one bit must be set in 0x{:x}",
+            block_group::TYPE_MASK
+        ));
+    }
+    if flags & block_group::SYSTEM != 0 && flags & (block_group::METADATA | block_group::DATA) != 0
+    {
+        return Err(format!(
+            "system chunk with data or metadata type: 0x{flags:x}"
+        ));
+    }
+    if !mixed && flags & block_group::METADATA != 0 && flags & block_group::DATA != 0 {
+        return Err(format!("mixed chunk type in non-mixed mode: 0x{flags:x}"));
+    }
+    if !profile_is_valid(flags, num_stripes, sub_stripes) {
+        return Err(format!(
+            "invalid num_stripes:sub_stripes {num_stripes}:{sub_stripes} for profile {profile}"
+        ));
+    }
+    Ok(())
+}
+
+fn stripe_loc(stripe: &Stripe) -> StripeLoc {
+    StripeLoc {
+        devid: stripe.devid.get(),
+        physical: stripe.offset.get(),
+    }
+}
+
+/// A chunk from the payload of a chunk item, or of the system chunk array.
+pub fn parse_chunk(logical: u64, data: &[u8], sectorsize: u32, mixed: bool) -> Result<ChunkEntry> {
+    let too_small = || Error::Corrupt(format!("chunk {logical}: the item is too small"));
+
+    let Ok((chunk, rest)) = Chunk::ref_from_prefix(data) else {
+        return Err(too_small());
+    };
+    if let Err(msg) = check_chunk(chunk, logical, sectorsize, mixed) {
+        return Err(Error::Corrupt(format!("chunk {logical}: {msg}")));
+    }
+
+    let num_stripes = usize::from(chunk.num_stripes.get());
+    let Ok((parsed_stripes, _)) = <[Stripe]>::ref_from_prefix_with_elems(rest, num_stripes) else {
+        return Err(too_small());
+    };
+    let mut stripes = Vec::with_capacity(num_stripes);
+    for stripe in parsed_stripes {
+        stripes.push(stripe_loc(stripe));
+    }
+
+    Ok(ChunkEntry {
+        start: logical,
+        length: chunk.length.get(),
+        flags: chunk.r#type.get(),
+        stripe_len: chunk.stripe_len.get(),
+        sub_stripes: usize::from(chunk.sub_stripes.get()),
+        stripes,
+    })
+}
+
+/// The chunks in the system chunk array of the superblock, which are needed to
+/// read the chunk tree, see `btrfs_read_sys_array()`.
+pub fn read_sys_array(sb: &SuperBlock, sectorsize: u32, mixed: bool) -> Result<ChunkMap> {
+    let size = sb.sys_chunk_array_size.get() as usize;
+    let Some(array) = sb.sys_chunk_array.get(..size) else {
+        return Err(Error::Corrupt(format!(
+            "sys_array_size {size} shouldn't exceed {} bytes",
+            sb.sys_chunk_array.len()
+        )));
+    };
+
+    let mut map = ChunkMap::default();
+    let mut offset = 0;
+    while offset < size {
+        let Ok((key, _)) = DiskKey::ref_from_prefix(&array[offset..]) else {
+            return Err(Error::Corrupt(format!(
+                "sys_array too short to read {} bytes at offset {offset}",
+                size_of::<DiskKey>()
+            )));
+        };
+        offset += size_of::<DiskKey>();
+
+        if KeyType(key.r#type) != KeyType::CHUNK_ITEM
+            || key.objectid.get() != objectid::FIRST_CHUNK_TREE
+        {
+            return Err(Error::Corrupt(format!(
+                "unexpected item type {} in sys_array at offset {offset}",
+                key.r#type
+            )));
+        }
+
+        // At least a chunk with one stripe must be there, the number of
+        // stripes tells how much more
+        let rest = &array[offset..];
+        let Ok((chunk, _)) = Chunk::ref_from_prefix(rest) else {
+            return Err(Error::Corrupt(format!(
+                "sys_array too short to read {} bytes at offset {offset}",
+                chunk_item_size(1)
+            )));
+        };
+        let num_stripes = usize::from(chunk.num_stripes.get());
+        if num_stripes == 0 {
+            return Err(Error::Corrupt(format!(
+                "invalid number of stripes {num_stripes} in sys_array at offset {offset}"
+            )));
+        }
+        let len = chunk_item_size(num_stripes);
+        let Some(item) = rest.get(..len) else {
+            return Err(Error::Corrupt(format!(
+                "sys_array too short to read {len} bytes at offset {offset}"
+            )));
+        };
+
+        map.insert(parse_chunk(key.offset.get(), item, sectorsize, mixed)?);
+        offset += len;
+    }
+    Ok(map)
+}
+
+#[cfg(test)]
+mod tests {
+    use super::*;
+    use zerocopy::{FromZeros, IntoBytes};
+
+    const START: u64 = SZ_1M as u64;
+    const SUB_STRIPE: u64 = 0x1000_0000;
+
+    /// Stripe `i` is on device `i + 1`, at `(i + 1) * SUB_STRIPE`.
+    fn entry(flags: u64, num_stripes: u64, sub_stripes: usize) -> ChunkEntry {
+        ChunkEntry {
+            start: START,
+            length: SZ_1G as u64,
+            flags,
+            stripe_len: STRIPE_LEN,
+            sub_stripes,
+            stripes: (0..num_stripes)
+                .map(|i| StripeLoc {
+                    devid: i + 1,
+                    physical: (i + 1) * SUB_STRIPE,
+                })
+                .collect(),
+        }
+    }
+
+    fn mapping(devid: u64, physical: u64, len: u64) -> Option<Mapping> {
+        Some(Mapping {
+            devid,
+            physical,
+            len,
+        })
+    }
+
+    #[test]
+    fn single_and_mirrored_profiles() {
+        let offset = 70000;
+        let single = entry(block_group::DATA, 1, 1);
+        assert_eq!(
+            map_read(&single, START + offset, 0),
+            mapping(1, SUB_STRIPE + offset, STRIPE_LEN - (offset - STRIPE_LEN))
+        );
+        assert_eq!(map_read(&single, START + offset, 1), None);
+
+        let raid1 = entry(block_group::METADATA | block_group::RAID1, 2, 1);
+        assert_eq!(num_copies(&raid1), 2);
+        assert_eq!(
+            map_read(&raid1, START + offset, 1),
+            mapping(
+                2,
+                2 * SUB_STRIPE + offset,
+                STRIPE_LEN - (offset - STRIPE_LEN)
+            )
+        );
+
+        let dup = entry(block_group::SYSTEM | block_group::DUP, 2, 1);
+        assert_eq!(map_read(&dup, START + (SZ_4K as u64), 1).unwrap().devid, 2);
+        assert_eq!(map_read(&dup, START + (SZ_4K as u64), 2), None);
+
+        // Outside of the chunk
+        assert_eq!(map_read(&single, START - 1, 0), None);
+        assert_eq!(map_read(&single, START + (SZ_1G as u64), 0), None);
+    }
+
+    #[test]
+    fn striped_profiles() {
+        // The 4th stripe of RAID0 over 3 devices is the 2nd one of device 1
+        let raid0 = entry(block_group::DATA | block_group::RAID0, 3, 1);
+        assert_eq!(
+            map_read(&raid0, START + 3 * STRIPE_LEN + 10, 0),
+            mapping(1, SUB_STRIPE + STRIPE_LEN + 10, STRIPE_LEN - 10)
+        );
+        assert_eq!(
+            map_read(&raid0, START + 4 * STRIPE_LEN + 5, 0),
+            mapping(2, 2 * SUB_STRIPE + STRIPE_LEN + 5, STRIPE_LEN - 5)
+        );
+
+        // The 4th stripe of RAID10 is on the 2nd pair, as the 2nd stripe
+        let raid10 = entry(block_group::DATA | block_group::RAID10, 4, 2);
+        assert_eq!(
+            map_read(&raid10, START + 3 * STRIPE_LEN + 7, 0),
+            mapping(3, 3 * SUB_STRIPE + STRIPE_LEN + 7, STRIPE_LEN - 7)
+        );
+        assert_eq!(
+            map_read(&raid10, START + 3 * STRIPE_LEN + 7, 1),
+            mapping(4, 4 * SUB_STRIPE + STRIPE_LEN + 7, STRIPE_LEN - 7)
+        );
+        assert_eq!(map_read(&raid10, START + 7, 2), None);
+
+        // RAID5 over 3 devices has 2 data stripes, and the parity moves on.
+        // The 4th data stripe is the 2nd one of the 2nd full stripe, which is
+        // rotated by 1.
+        let raid5 = entry(block_group::DATA | block_group::RAID5, 3, 1);
+        assert_eq!(num_copies(&raid5), 1);
+        assert_eq!(
+            map_read(&raid5, START + 3 * STRIPE_LEN + 9, 0),
+            mapping(3, 3 * SUB_STRIPE + STRIPE_LEN + 9, STRIPE_LEN - 9)
+        );
+        assert_eq!(map_read(&raid5, START + 9, 1), None);
+    }
+
+    fn chunk_bytes(flags: u64, num_stripes: u16, stripe_len: u64) -> Vec<u8> {
+        let mut chunk = Chunk::new_zeroed();
+        chunk.length = (SZ_8M as u64).into();
+        chunk.stripe_len = stripe_len.into();
+        chunk.r#type = flags.into();
+        chunk.sector_size = (SZ_4K as u32).into();
+        chunk.num_stripes = num_stripes.into();
+        chunk.sub_stripes = 1.into();
+
+        let mut bytes = chunk.as_bytes().to_vec();
+        for _ in 0..num_stripes {
+            bytes.extend_from_slice(Stripe::new_zeroed().as_bytes());
+        }
+        bytes
+    }
+
+    #[test]
+    fn invalid_chunks_are_refused() {
+        const SECTORSIZE: u32 = SZ_4K as u32;
+        let ok = chunk_bytes(block_group::DATA, 1, STRIPE_LEN);
+        assert_eq!(
+            parse_chunk(START, &ok, SECTORSIZE, false)
+                .unwrap()
+                .stripes
+                .len(),
+            1
+        );
+
+        let bad_stripe_len = chunk_bytes(block_group::DATA, 1, SZ_4K as u64);
+        assert!(parse_chunk(START, &bad_stripe_len, SECTORSIZE, false).is_err());
+
+        let raid1_with_one_stripe =
+            chunk_bytes(block_group::DATA | block_group::RAID1, 1, STRIPE_LEN);
+        assert!(parse_chunk(START, &raid1_with_one_stripe, SECTORSIZE, false).is_err());
+
+        let no_stripes = chunk_bytes(block_group::DATA, 0, STRIPE_LEN);
+        assert!(parse_chunk(START, &no_stripes, SECTORSIZE, false).is_err());
+
+        let mixed = chunk_bytes(block_group::DATA | block_group::METADATA, 1, STRIPE_LEN);
+        assert!(parse_chunk(START, &mixed, SECTORSIZE, false).is_err());
+        assert!(parse_chunk(START, &mixed, SECTORSIZE, true).is_ok());
+
+        let remapped = chunk_bytes(block_group::DATA | block_group::REMAPPED, 1, STRIPE_LEN);
+        assert!(parse_chunk(START, &remapped, SECTORSIZE, false).is_err());
+
+        // Unaligned, and the second stripe is cut off
+        assert!(parse_chunk(START + 1, &ok, SECTORSIZE, false).is_err());
+        let two = chunk_bytes(block_group::DATA | block_group::RAID0, 2, STRIPE_LEN);
+        assert!(parse_chunk(START, &two[..two.len() - 1], SECTORSIZE, false).is_err());
+    }
+}
diff --git a/rust/src/sizes.rs b/rust/src/sizes.rs
index eb7aeea7bd3c..370c59056da9 100644
--- a/rust/src/sizes.rs
+++ b/rust/src/sizes.rs
@@ -11,6 +11,7 @@ pub const SZ_64K: usize = 64 * 1024;
 pub const SZ_1M: usize = 1024 * 1024;
 pub const SZ_2M: usize = 2 * 1024 * 1024;
 pub const SZ_4M: usize = 4 * 1024 * 1024;
+pub const SZ_8M: usize = 8 * 1024 * 1024;
 pub const SZ_64M: usize = 64 * 1024 * 1024;
 pub const SZ_1G: usize = 1024 * 1024 * 1024;
 
-- 
2.56.1

