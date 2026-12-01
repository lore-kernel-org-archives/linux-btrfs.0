Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796111858;
	b=fCPgg6h8QS3epd3AjeKoifqNWU2ZkeICUsNnQXILHoX81slfaM5tb+V3K0kgOAqfPXFA
	 8D5LUmqAZ6YuWFt4TKMhekVDshGH66/F1DUfkeAUA80GIqyUMKL4LnOpvsr1Rw2qqiVdr
	 ZEFtfJOrB1/qk4kPIvGElXbS3XN1EJ+KEw4EqnFhI4m7rj7mIjKN8X9Uyg+2S0aQGJpSo
	 07UO6ulDUR4N6omLAvf5LC9JMADqwpXly98XCzfVp9OFo0SKn1zOauJsD3eHt4iO6XtkD
	 4GUkTkgMUUmYeDP8p6GB72s3Ahmqj1jCbZioNBrTABvYOmMR5iL6tuLlQnogVUKdHFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796111858;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:Received:
	 Received:From:To:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding:X-Rspamd-Queue-Id:
	 X-Spam-Level:X-Rspamd-Server:X-Rspamd-Action:X-Spam-Flag:
	 X-Spamd-Result:X-Spam-Score;
	bh=3m3cBw0339E7BMAIDlJj6yuP33z+3e5PVx6nuVnDZ6I=;
	b=fmvrfn+ClQ/rByoVwiMLZeHjHmujw470Mps7PCycBlWYitfSGNsCvOgPEPZMM9y9M4sN
	 ChkobsQfDDI1QDRLT0ePd2EdG+vzTO6OnL+WampoC74bKNURzg/5f86lfUQB/cLtR+0rd
	 gK+j3X7Fc0Mgs8HY9Cr2tHDPAw+Nt4ktgeowCvfZHaOPpb7TBl8vpW1sbCGnNZgTrAa5Z
	 uqMdkp1Uxlndk/Z5TwwqiwOCT3aGXg9v4mi2eprX5FVs6QEF2VTmNnFrPYjWVHwN3F5T3
	 xuot5J43Ceyvhb737LtWUA4md9irfGZAFjD+WFJDvNxp5h6uoMiMy4Gt+nuiaKl6U/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=gt4o78cw;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=gt4o78cw;
	arc=none smtp.remote-ip=195.135.223.131
Received: from smtp-out2.suse.de (smtp-out2.suse.de [195.135.223.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96EC6606A338
	for <linux-btrfs@vger.kernel.org>; Tue,  1 Dec 2026 07:57:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 96EC6606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=gt4o78cw;
	dkim=pass (1024-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=gt4o78cw
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org [IPv6:2a07:de40:b281:104:10:150:64:97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out2.suse.de (Postfix) with ESMTPS id 1C74D1F7EC
	for <linux-btrfs@vger.kernel.org>; Tue,  1 Dec 2026 07:57:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=susede1;
	t=1796111856; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=3m3cBw0339E7BMAIDlJj6yuP33z+3e5PVx6nuVnDZ6I=;
	b=gt4o78cwLo6Kn0HQ97Cyl7jFVIPCMWG6G/x6GeVH7QtXUUc3kkMhzTZVIPrgqJhQd4q+qD
	lQocbXqiIsFL06IOnfnJeDSG2SUO0ia5dzzq3bNq+eXWXOS120XVQKEbBO6rDuicJM7hJ3
	fpVKKMKtIcCqpJQ9/GFIDqWIZ1qmMs8=
Authentication-Results: smtp-out2.suse.de;
	dkim=pass header.d=suse.com header.s=susede1 header.b=gt4o78cw
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=susede1;
	t=1796111856; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=3m3cBw0339E7BMAIDlJj6yuP33z+3e5PVx6nuVnDZ6I=;
	b=gt4o78cwLo6Kn0HQ97Cyl7jFVIPCMWG6G/x6GeVH7QtXUUc3kkMhzTZVIPrgqJhQd4q+qD
	lQocbXqiIsFL06IOnfnJeDSG2SUO0ia5dzzq3bNq+eXWXOS120XVQKEbBO6rDuicJM7hJ3
	fpVKKMKtIcCqpJQ9/GFIDqWIZ1qmMs8=
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 079AB134E9
	for <linux-btrfs@vger.kernel.org>; Tue,  1 Dec 2026 07:57:34 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id WbkGJ9h9DmsnMgAAD6G6ig:T14
	(envelope-from <wqu@suse.com>)
	for <linux-btrfs@vger.kernel.org>; Tue, 01 Dec 2026 07:57:34 +0000
From: Qu Wenruo <wqu@suse.com>
To: linux-btrfs@vger.kernel.org
Subject: [PATCH 13/15] btrfs-progs: rust: fs: add tree search
Date: Tue,  1 Dec 2026 18:26:48 +1030
Message-ID: <55a78a65df54c0dd25c06cb9570a7a05fdb4be53.1796111695.git.wqu@suse.com>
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
X-Rspamd-Queue-Id: 1C74D1F7EC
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
	DBL_BLOCKED_OPENRESOLVER(0.00)[suse.com:dkim,imap1.dmz-prg2.suse.org:rdns,imap1.dmz-prg2.suse.org:helo]
X-Spam-Score: -12.01

Implement read-only tree search and traversal in rust/src/fs/search.rs:
- search_slot(): finds a key in a tree starting at root, returning the
  path and exact match boolean, mirroring btrfs_search_slot()
- path_item(): gets the borrowed key and data slice at current slot
- next_item() and prev_item(): advances or steps back item by item,
  navigating through leaves as needed (mirroring btrfs_next_item())

Implement tree root lookup in rust/src/fs/root.rs:
- find_root(): finds the newest root item for a given objectid in the
  root tree, mirroring btrfs_find_last_root()

Add unit tests and a test tree synthesis harness in rust/src/fs/testutil.rs.
---
 rust/src/fs/mod.rs      |  10 +-
 rust/src/fs/root.rs     | 102 ++++++++++
 rust/src/fs/search.rs   | 405 ++++++++++++++++++++++++++++++++++++++++
 rust/src/fs/testutil.rs | 165 ++++++++++++++++
 4 files changed, 680 insertions(+), 2 deletions(-)
 create mode 100644 rust/src/fs/root.rs
 create mode 100644 rust/src/fs/search.rs
 create mode 100644 rust/src/fs/testutil.rs

diff --git a/rust/src/fs/mod.rs b/rust/src/fs/mod.rs
index c257b08aab44..7154e83e3571 100644
--- a/rust/src/fs/mod.rs
+++ b/rust/src/fs/mod.rs
@@ -4,13 +4,19 @@
 
 pub mod device;
 pub mod error;
+pub mod root;
+pub mod search;
 pub mod superblock;
+#[cfg(test)]
+pub mod testutil;
 pub mod tree_block;
 pub mod volumes;
 
 pub use error::{Error, Result};
+pub use root::find_root;
+pub use search::{next_item, path_item, prev_item, search_slot, Path, PathEntry};
 
-use std::path::Path;
+use std::path::Path as FilePath;
 
 use crate::disk::block::{self, item_data, View};
 use crate::disk::consts::{incompat, objectid, super_offset};
@@ -51,7 +57,7 @@ impl Fs {
     /// Open the filesystem of `device`, with the primary superblock of it.
     /// If the filesystem has multiple devices, scans for the other devices
     /// using `libblkid`.
-    pub fn open(device: &Path) -> Result<Fs> {
+    pub fn open(device: &FilePath) -> Result<Fs> {
         let sb_bytenr = super_offset(0);
         let (first, superblock) = open_device(device, sb_bytenr)?;
         check_compatibility(&superblock)?;
diff --git a/rust/src/fs/root.rs b/rust/src/fs/root.rs
new file mode 100644
index 000000000000..9e8858ec498e
--- /dev/null
+++ b/rust/src/fs/root.rs
@@ -0,0 +1,102 @@
+//! Finding the root of a tree, see `btrfs_find_last_root()`.
+
+use crate::disk::consts::limits;
+use crate::disk::{Key, KeyType, RootItem, LEGACY_ROOT_ITEM_SIZE};
+use crate::fs::error::{Error, Result};
+use crate::fs::search::{path_item, prev_item, search_slot};
+use crate::fs::{Fs, Root};
+use zerocopy::{FromZeros, IntoBytes};
+
+/// A root item that is shorter than the current one is a legacy one, the
+/// fields it has not are zero.
+fn parse_root_item(data: &[u8]) -> Result<RootItem> {
+    if data.len() < LEGACY_ROOT_ITEM_SIZE {
+        return Err(Error::Corrupt(format!(
+            "root item is too small: {} < {LEGACY_ROOT_ITEM_SIZE}",
+            data.len()
+        )));
+    }
+    let len = data.len().min(size_of::<RootItem>());
+    let mut item = RootItem::new_zeroed();
+    item.as_mut_bytes()[..len].copy_from_slice(&data[..len]);
+    Ok(item)
+}
+
+/// The root of the tree `objectid`, from its newest root item in the root
+/// tree. `None` if there is no such tree.
+pub fn find_root(fs: &Fs, objectid: u64) -> Result<Option<Root>> {
+    let key = Key {
+        objectid,
+        r#type: KeyType::ROOT_ITEM,
+        offset: u64::MAX,
+    };
+    let (mut path, _) = search_slot(fs, &fs.tree_root, &key)?;
+    if !prev_item(fs, &mut path)? {
+        return Ok(None);
+    }
+    let Some((found, data)) = path_item(&path)? else {
+        return Ok(None);
+    };
+    if found.objectid != objectid || found.r#type != KeyType::ROOT_ITEM {
+        return Ok(None);
+    }
+
+    let item = parse_root_item(data)?;
+    if usize::from(item.level) >= limits::MAX_LEVEL {
+        return Err(Error::Corrupt(format!(
+            "root item of tree {objectid} has a level too big: {}",
+            item.level
+        )));
+    }
+    Ok(Some(Root {
+        key: found,
+        bytenr: item.bytenr.get(),
+        level: item.level,
+        generation: item.generation.get(),
+    }))
+}
+
+#[cfg(test)]
+mod tests {
+    use super::*;
+    use crate::disk::DiskKey;
+    use crate::fs::testutil::*;
+
+    const ROOT_LEAF: u64 = 0x120000;
+
+    fn root_item(bytenr: u64, level: u8, generation: u64) -> (DiskKey, Vec<u8>) {
+        let mut item = RootItem::new_zeroed();
+        item.bytenr = bytenr.into();
+        item.level = level;
+        item.generation = generation.into();
+        (
+            key(300, KeyType::ROOT_ITEM, generation),
+            item.as_bytes().to_vec(),
+        )
+    }
+
+    #[test]
+    fn find_newest_root() {
+        let items = [root_item(0x130000, 0, 5), root_item(0x140000, 1, 6)];
+        let blocks = [(ROOT_LEAF, leaf(ROOT_LEAF, 6, &items))];
+        let device = TestDevice::new("root", &device_image((ROOT_LEAF, 0), &blocks));
+        let fs = Fs::open(&device.0).unwrap();
+
+        let root = find_root(&fs, 300).unwrap().unwrap();
+        assert_eq!(root.bytenr, 0x140000);
+        assert_eq!(root.level, 1);
+        assert_eq!(root.generation, 6);
+        assert_eq!(root.key.objectid, 300);
+        assert_eq!(root.key.offset, 6);
+    }
+
+    #[test]
+    fn root_not_found() {
+        let items = [root_item(0x130000, 0, 5)];
+        let blocks = [(ROOT_LEAF, leaf(ROOT_LEAF, 6, &items))];
+        let device = TestDevice::new("noroot", &device_image((ROOT_LEAF, 0), &blocks));
+        let fs = Fs::open(&device.0).unwrap();
+
+        assert_eq!(find_root(&fs, 400).unwrap(), None);
+    }
+}
diff --git a/rust/src/fs/search.rs b/rust/src/fs/search.rs
new file mode 100644
index 000000000000..43eca4e7da9e
--- /dev/null
+++ b/rust/src/fs/search.rs
@@ -0,0 +1,405 @@
+//! Searching a tree, see `btrfs_search_slot()` and `btrfs_next_item()`.
+
+use crate::disk::block::{self, item_data, View};
+use crate::disk::Key;
+use crate::fs::error::{Error, Result};
+use crate::fs::tree_block::{read_tree_block, Check};
+use crate::fs::{Fs, Root};
+
+/// A block of the path, and the slot taken in it.
+pub struct PathEntry {
+    pub bytenr: u64,
+    pub buf: Vec<u8>,
+    pub slot: usize,
+}
+
+/// The blocks from a leaf up to the root node, `levels[0]` is the leaf. It
+/// owns the blocks, so it stays valid until it is dropped.
+pub struct Path {
+    pub levels: Vec<PathEntry>,
+}
+
+fn view(entry: &PathEntry) -> Result<View<'_>> {
+    match block::parse_block(&entry.buf) {
+        Ok(v) => Ok(v),
+        Err(e) => Err(Error::Corrupt(format!(
+            "bad tree block {}, {e}",
+            entry.bytenr
+        ))),
+    }
+}
+
+fn nritems(entry: &PathEntry) -> Result<usize> {
+    Ok(match view(entry)? {
+        View::Node { ptrs, .. } => ptrs.len(),
+        View::Leaf { items, .. } => items.len(),
+    })
+}
+
+/// Find `key` in the tree with the root `root`. This is the read only
+/// part of `btrfs_search_slot()`.
+///
+/// Returns the path to the leaf, and if the key was found. If not, the slot is
+/// where the key would be inserted: the first item that is larger, which is
+/// past the last item of the leaf if there is none in the leaf.
+pub fn search_slot(fs: &Fs, root: &Root, key: &Key) -> Result<(Path, bool)> {
+    let mut levels = Vec::new();
+    let mut bytenr = root.bytenr;
+    let mut check = Check {
+        level: Some(root.level),
+        generation: Some(root.generation),
+    };
+
+    loop {
+        let buf = read_tree_block(fs, bytenr, &check)?;
+        let entry = PathEntry {
+            bytenr,
+            buf,
+            slot: 0,
+        };
+
+        let slot: usize;
+        let exact: bool;
+        let child: Option<(u64, Check)>;
+
+        match view(&entry)? {
+            View::Node { header, ptrs } => {
+                slot = match ptrs.binary_search_by(|ptr| Key::from(&ptr.key).cmp(key)) {
+                    Ok(slot) => slot,
+                    Err(slot) if slot > 0 => slot - 1,
+                    Err(_) => 0,
+                };
+                let Some(ptr) = ptrs.get(slot) else {
+                    return Err(Error::Corrupt(format!(
+                        "bad tree block {bytenr}, the node is empty"
+                    )));
+                };
+                exact = false;
+                child = Some((
+                    ptr.blockptr.get(),
+                    Check {
+                        level: Some(header.level - 1),
+                        generation: Some(ptr.generation.get()),
+                    },
+                ));
+            }
+            View::Leaf { items, .. } => {
+                match items.binary_search_by(|item| Key::from(&item.key).cmp(key)) {
+                    Ok(s) => {
+                        slot = s;
+                        exact = true;
+                    }
+                    Err(s) => {
+                        slot = s;
+                        exact = false;
+                    }
+                }
+                child = None;
+            }
+        }
+
+        levels.push(PathEntry { slot, ..entry });
+        match child {
+            Some((child_bytenr, child_check)) => {
+                bytenr = child_bytenr;
+                check = child_check;
+            }
+            None => {
+                levels.reverse();
+                return Ok((Path { levels }, exact));
+            }
+        }
+    }
+}
+
+/// The item that the path points at, `None` if the slot is past the last item
+/// of the leaf. The data is in the path.
+pub fn path_item(path: &Path) -> Result<Option<(Key, &[u8])>> {
+    let entry = &path.levels[0];
+    let View::Leaf { items, data, .. } = view(entry)? else {
+        return Err(Error::Corrupt(format!(
+            "bad tree block {}, the path does not end in a leaf",
+            entry.bytenr
+        )));
+    };
+    let Some(item) = items.get(entry.slot) else {
+        return Ok(None);
+    };
+    let data = match item_data(data, item) {
+        Ok(d) => d,
+        Err(e) => {
+            return Err(Error::Corrupt(format!(
+                "bad tree block {}, {e}",
+                entry.bytenr
+            )))
+        }
+    };
+    Ok(Some((Key::from(&item.key), data)))
+}
+
+fn read_child(fs: &Fs, path: &mut Path, level: usize, last_slot: bool) -> Result<()> {
+    let parent = &path.levels[level];
+    let bytenr: u64;
+    let check: Check;
+    match view(parent)? {
+        View::Node { header, ptrs } => {
+            let Some(ptr) = ptrs.get(parent.slot) else {
+                return Err(Error::Corrupt(format!(
+                    "bad node block {}, slot {} >= nritems {}",
+                    parent.bytenr,
+                    parent.slot,
+                    ptrs.len()
+                )));
+            };
+            bytenr = ptr.blockptr.get();
+            check = Check {
+                level: Some(header.level - 1),
+                generation: Some(ptr.generation.get()),
+            };
+        }
+        View::Leaf { .. } => unreachable!(),
+    }
+
+    let buf = read_tree_block(fs, bytenr, &check)?;
+    path.levels[level - 1] = PathEntry {
+        bytenr,
+        buf,
+        slot: 0,
+    };
+
+    // The slot of the child, the first one or the last one
+    let child = &mut path.levels[level - 1];
+    let count = nritems(child)?;
+    if last_slot {
+        child.slot = if level > 1 {
+            count.saturating_sub(1)
+        } else {
+            count
+        };
+    }
+    Ok(())
+}
+
+/// Go to the first item of the next leaf. `false` if there is none.
+fn next_leaf(fs: &Fs, path: &mut Path) -> Result<bool> {
+    // Up to the first node that has a pointer after the one taken
+    let mut level = 1;
+    while level < path.levels.len() {
+        if path.levels[level].slot + 1 < nritems(&path.levels[level])? {
+            path.levels[level].slot += 1;
+            break;
+        }
+        level += 1;
+    }
+    if level == path.levels.len() {
+        return Ok(false);
+    }
+
+    // And down along the first pointers
+    while level > 0 {
+        read_child(fs, path, level, false)?;
+        level -= 1;
+    }
+    Ok(true)
+}
+
+/// Go to the last item of the previous leaf, with the slot past the last item
+/// of it. `false` if there is none.
+fn prev_leaf(fs: &Fs, path: &mut Path) -> Result<bool> {
+    let mut level = 1;
+    while level < path.levels.len() {
+        if path.levels[level].slot > 0 {
+            path.levels[level].slot -= 1;
+            break;
+        }
+        level += 1;
+    }
+    if level == path.levels.len() {
+        return Ok(false);
+    }
+
+    while level > 0 {
+        read_child(fs, path, level, true)?;
+        level -= 1;
+    }
+    Ok(true)
+}
+
+/// Go to the next item, maybe in the next leaf, like `btrfs_next_item()`.
+/// `false` if there is no more item.
+pub fn next_item(fs: &Fs, path: &mut Path) -> Result<bool> {
+    path.levels[0].slot += 1;
+    // A leaf may have no items
+    while path.levels[0].slot >= nritems(&path.levels[0])? {
+        if !next_leaf(fs, path)? {
+            return Ok(false);
+        }
+    }
+    Ok(true)
+}
+
+/// Go to the previous item, maybe in the previous leaf. `false` if there is no
+/// more item before it.
+pub fn prev_item(fs: &Fs, path: &mut Path) -> Result<bool> {
+    loop {
+        let slot = path.levels[0].slot.min(nritems(&path.levels[0])?);
+        if slot > 0 {
+            path.levels[0].slot = slot - 1;
+            return Ok(true);
+        }
+        if !prev_leaf(fs, path)? {
+            return Ok(false);
+        }
+    }
+}
+
+#[cfg(test)]
+mod tests {
+    use super::*;
+    use crate::disk::{DiskKey, KeyType};
+    use crate::fs::testutil::*;
+
+    const NODE: u64 = 0x130000;
+    const LEAF1: u64 = 0x140000;
+    const LEAF2: u64 = 0x150000;
+
+    fn search_key(offset: u64) -> Key {
+        Key {
+            objectid: 300,
+            r#type: KeyType::INODE_ITEM,
+            offset,
+        }
+    }
+
+    fn item(offset: u64) -> (DiskKey, Vec<u8>) {
+        (key(300, KeyType::INODE_ITEM, offset), vec![offset as u8; 8])
+    }
+
+    /// A tree of two levels: a node, and the leaves with the offsets 10 and
+    /// 20, and 30 and 40.
+    fn open_tree(name: &str, leaf2: Vec<u8>) -> (TestDevice, Fs, Root) {
+        let blocks = [
+            (
+                NODE,
+                node(
+                    NODE,
+                    1,
+                    6,
+                    &[
+                        (key(300, KeyType::INODE_ITEM, 10), LEAF1, 6),
+                        (key(300, KeyType::INODE_ITEM, 30), LEAF2, 6),
+                    ],
+                ),
+            ),
+            (LEAF1, leaf(LEAF1, 6, &[item(10), item(20)])),
+            (LEAF2, leaf2),
+        ];
+        let device = TestDevice::new(name, &device_image((0x120000, 0), &blocks));
+        let fs = Fs::open(&device.0).unwrap();
+        let root = Root {
+            key: Key {
+                objectid: 300,
+                r#type: KeyType::ROOT_ITEM,
+                offset: 0,
+            },
+            bytenr: NODE,
+            level: 1,
+            generation: 6,
+        };
+        (device, fs, root)
+    }
+
+    fn good_leaf2() -> Vec<u8> {
+        leaf(LEAF2, 6, &[item(30), item(40)])
+    }
+
+    /// The offset of the key that the path points at
+    fn offset_at(path: &Path) -> Option<u64> {
+        path_item(path).unwrap().map(|(key, _)| key.offset)
+    }
+
+    #[test]
+    fn exact_match_and_insertion_points() {
+        let (_device, fs, root) = open_tree("search", good_leaf2());
+
+        // First item, exact
+        let (path, exact) = search_slot(&fs, &root, &search_key(10)).unwrap();
+        assert!(exact);
+        assert_eq!(offset_at(&path), Some(10));
+
+        // Between two items of a leaf
+        let (path, exact) = search_slot(&fs, &root, &search_key(15)).unwrap();
+        assert!(!exact);
+        assert_eq!(offset_at(&path), Some(20));
+
+        // The last item of the first leaf
+        let (path, exact) = search_slot(&fs, &root, &search_key(20)).unwrap();
+        assert!(exact);
+        assert_eq!(offset_at(&path), Some(20));
+
+        // Between leaves
+        let (path, exact) = search_slot(&fs, &root, &search_key(25)).unwrap();
+        assert!(!exact);
+        assert_eq!(path.levels[0].bytenr, LEAF1);
+        assert_eq!(offset_at(&path), None);
+
+        // First item of the second leaf
+        let (path, exact) = search_slot(&fs, &root, &search_key(30)).unwrap();
+        assert!(exact);
+        assert_eq!(offset_at(&path), Some(30));
+
+        // Past the last item of the tree
+        let (path, exact) = search_slot(&fs, &root, &search_key(45)).unwrap();
+        assert!(!exact);
+        assert_eq!(path.levels[0].bytenr, LEAF2);
+        assert_eq!(offset_at(&path), None);
+    }
+
+    #[test]
+    fn item_iteration() {
+        let (_device, fs, root) = open_tree("iterate", good_leaf2());
+
+        // Iterate forward from the first item
+        let (mut path, exact) = search_slot(&fs, &root, &search_key(10)).unwrap();
+        assert!(exact);
+        assert_eq!(offset_at(&path), Some(10));
+
+        assert!(next_item(&fs, &mut path).unwrap());
+        assert_eq!(offset_at(&path), Some(20));
+
+        assert!(next_item(&fs, &mut path).unwrap());
+        assert_eq!(offset_at(&path), Some(30));
+
+        assert!(next_item(&fs, &mut path).unwrap());
+        assert_eq!(offset_at(&path), Some(40));
+
+        assert!(!next_item(&fs, &mut path).unwrap());
+
+        // Iterate backwards from the insertion point past the last item
+        let (mut path, exact) = search_slot(&fs, &root, &search_key(50)).unwrap();
+        assert!(!exact);
+        assert_eq!(offset_at(&path), None);
+
+        assert!(prev_item(&fs, &mut path).unwrap());
+        assert_eq!(offset_at(&path), Some(40));
+
+        assert!(prev_item(&fs, &mut path).unwrap());
+        assert_eq!(offset_at(&path), Some(30));
+
+        assert!(prev_item(&fs, &mut path).unwrap());
+        assert_eq!(offset_at(&path), Some(20));
+
+        assert!(prev_item(&fs, &mut path).unwrap());
+        assert_eq!(offset_at(&path), Some(10));
+
+        assert!(!prev_item(&fs, &mut path).unwrap());
+    }
+
+    #[test]
+    fn iteration_crosses_empty_leaves() {
+        let (_device, fs, root) = open_tree("empty_leaf", leaf(LEAF2, 6, &[]));
+        let (mut path, _) = search_slot(&fs, &root, &search_key(20)).unwrap();
+        assert_eq!(offset_at(&path), Some(20));
+        assert!(!next_item(&fs, &mut path).unwrap());
+    }
+}
diff --git a/rust/src/fs/testutil.rs b/rust/src/fs/testutil.rs
new file mode 100644
index 000000000000..546e6d737b93
--- /dev/null
+++ b/rust/src/fs/testutil.rs
@@ -0,0 +1,165 @@
+//! Test data: a device that has a superblock, a chunk tree and more blocks.
+
+use std::path::PathBuf;
+
+use crate::disk::consts::{block_group, csum_type, limits, objectid, super_offset};
+use crate::disk::{csum, Chunk, DiskKey, Header, Item, KeyPtr, KeyType, Stripe};
+use crate::fs::superblock::tests::{update_csum, valid_superblock};
+use crate::sizes::*;
+use zerocopy::{FromZeros, IntoBytes};
+
+pub const NODESIZE: usize = SZ_16K;
+pub const HEADER_SIZE: usize = size_of::<Header>();
+
+/// The first chunk, of 1MiB. A logical address in it is on the device at the
+/// same address, as in the chunk of data.
+pub const SYSTEM_START: u64 = SZ_1M as u64;
+pub const DATA_START: u64 = (2 * SZ_1M) as u64;
+pub const CHUNK_ROOT: u64 = (SZ_1M + SZ_64K) as u64;
+
+pub fn key(objectid: u64, key_type: KeyType, offset: u64) -> DiskKey {
+    DiskKey {
+        objectid: objectid.into(),
+        r#type: key_type.0,
+        offset: offset.into(),
+    }
+}
+
+fn finish_block(buf: &mut [u8]) {
+    let csum = csum::compute(csum_type::CRC32, &buf[limits::CSUM_SIZE..]).unwrap();
+    buf[..limits::CSUM_SIZE].copy_from_slice(&csum);
+}
+
+fn block_with_header(bytenr: u64, level: u8, generation: u64, nritems: usize) -> Vec<u8> {
+    let mut header = Header::new_zeroed();
+    header.bytenr = bytenr.into();
+    header.fsid = [0x11; 16];
+    header.generation = generation.into();
+    header.owner = objectid::CHUNK_TREE.into();
+    header.nritems = (nritems as u32).into();
+    header.level = level;
+
+    let mut buf = vec![0u8; NODESIZE];
+    buf[..HEADER_SIZE].copy_from_slice(header.as_bytes());
+    buf
+}
+
+/// A leaf with the items, with a valid checksum.
+pub fn leaf(bytenr: u64, generation: u64, items: &[(DiskKey, Vec<u8>)]) -> Vec<u8> {
+    let mut buf = block_with_header(bytenr, 0, generation, items.len());
+    let mut data_end = NODESIZE - HEADER_SIZE;
+    for (i, (key, data)) in items.iter().enumerate() {
+        data_end -= data.len();
+        let item = Item {
+            key: *key,
+            offset: (data_end as u32).into(),
+            size: (data.len() as u32).into(),
+        };
+        let at = HEADER_SIZE + i * size_of::<Item>();
+        buf[at..at + size_of::<Item>()].copy_from_slice(item.as_bytes());
+        buf[HEADER_SIZE + data_end..][..data.len()].copy_from_slice(data);
+    }
+    finish_block(&mut buf);
+    buf
+}
+
+/// A node with pointers to other blocks, with a valid checksum.
+pub fn node(bytenr: u64, level: u8, generation: u64, ptrs: &[(DiskKey, u64, u64)]) -> Vec<u8> {
+    let mut buf = block_with_header(bytenr, level, generation, ptrs.len());
+    for (i, (key, blockptr, ptr_gen)) in ptrs.iter().enumerate() {
+        let ptr = KeyPtr {
+            key: *key,
+            blockptr: (*blockptr).into(),
+            generation: (*ptr_gen).into(),
+        };
+        let at = HEADER_SIZE + i * size_of::<KeyPtr>();
+        buf[at..at + size_of::<KeyPtr>()].copy_from_slice(ptr.as_bytes());
+    }
+    finish_block(&mut buf);
+    buf
+}
+
+/// A chunk item for a chunk of 1MiB with single replication.
+pub fn chunk_item(flags: u64, start: u64) -> Vec<u8> {
+    let mut chunk = Chunk::new_zeroed();
+    chunk.length = (SZ_1M as u64).into();
+    chunk.stripe_len = (SZ_64K as u64).into();
+    chunk.r#type = flags.into();
+    chunk.sector_size = (SZ_4K as u32).into();
+    chunk.num_stripes = 1.into();
+    chunk.sub_stripes = 1.into();
+
+    let mut stripe = Stripe::new_zeroed();
+    stripe.devid = 1.into();
+    stripe.offset = start.into();
+    [chunk.as_bytes(), stripe.as_bytes()].concat()
+}
+
+pub fn chunk_key(start: u64) -> DiskKey {
+    key(objectid::FIRST_CHUNK_TREE, KeyType::CHUNK_ITEM, start)
+}
+
+/// The chunk tree: a leaf with the system chunk and the data chunk.
+pub fn chunk_tree_leaf() -> Vec<u8> {
+    leaf(
+        CHUNK_ROOT,
+        5,
+        &[
+            (
+                chunk_key(SYSTEM_START),
+                chunk_item(block_group::SYSTEM, SYSTEM_START),
+            ),
+            (
+                chunk_key(DATA_START),
+                chunk_item(block_group::DATA, DATA_START),
+            ),
+        ],
+    )
+}
+
+/// A device of 3MiB, with the superblock which has the system chunk, the chunk
+/// tree, and the `blocks` at their addresses. The root of the root tree is
+/// `tree_root`: the address and the level.
+pub fn device_image(tree_root: (u64, u8), blocks: &[(u64, Vec<u8>)]) -> Vec<u8> {
+    let mut sb = valid_superblock();
+    sb.chunk_root = CHUNK_ROOT.into();
+    sb.chunk_root_generation = 5.into();
+    sb.root = tree_root.0.into();
+    sb.root_level = tree_root.1;
+    sb.generation = 6.into();
+    sb.dev_item.devid = 1.into();
+
+    let array = [
+        chunk_key(SYSTEM_START).as_bytes(),
+        &chunk_item(block_group::SYSTEM, SYSTEM_START),
+    ]
+    .concat();
+    assert_eq!(array.len(), sb.sys_chunk_array_size.get() as usize);
+    sb.sys_chunk_array[..array.len()].copy_from_slice(&array);
+    update_csum(&mut sb);
+
+    let mut image = vec![0u8; 3 * SZ_1M];
+    image[super_offset(0) as usize..][..SZ_4K].copy_from_slice(sb.as_bytes());
+    image[CHUNK_ROOT as usize..][..NODESIZE].copy_from_slice(&chunk_tree_leaf());
+    for (bytenr, block) in blocks {
+        image[*bytenr as usize..][..block.len()].copy_from_slice(block);
+    }
+    image
+}
+
+/// A device in a file, which is removed on drop.
+pub struct TestDevice(pub PathBuf);
+
+impl TestDevice {
+    pub fn new(name: &str, image: &[u8]) -> TestDevice {
+        let path = std::env::temp_dir().join(format!("btrfs-rs-{}-{name}.img", std::process::id()));
+        std::fs::write(&path, image).unwrap();
+        TestDevice(path)
+    }
+}
+
+impl Drop for TestDevice {
+    fn drop(&mut self) {
+        let _ = std::fs::remove_file(&self.0);
+    }
+}
-- 
2.56.1

