Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796111856;
	b=H4k9cWAvVbZ7mFbd6Lb+4zYewITlIeyww66h7P0Sa9ZCHEBygi1+uxTl6osbBNHyjgMH
	 2YFL/5boeDt43n1xeRyGzTW0uJoRqlj3ZglpnTWN1Qr5cpnRMKHPFq6fxxBMaWoapD2HZ
	 igAo01jHsuMBMP1GkWIt37WMtRozdzvlUVKW7DelZLBCMTo7V3gRP1KTDglLqzXfRNhWr
	 KviLZf92E/Eb/O44Fe6/R1STUAizRgyfxhUnNHLogqHm6QkIcfoQDe3G3F8+oPnRk59je
	 wI4QrBqB/jnVrZTTHybVTOP6e4OD08ZKorhmSQuDMSwL2C7LnrsgzLKMqZZ9Odsp46A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796111856;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:Received:
	 Received:From:To:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding:X-Spam-Flag:
	 X-Spam-Level:X-Spamd-Result:X-Spam-Score;
	bh=V4+siMohk1KgypJdKCxAQM5rriYgzJM/RJ3kDBB9Rx8=;
	b=CSe+aVkKhn8Hcf1doeML5YsCLvKtcf+YodPH77tSziahonqnoyPFq7YSTfxEYaW1M74K
	 YK2e0FsHMQiVDgB/TRUzTWrtedcFhnL+N6O1qck08P1wTNb2i/bPdK0YmXGvtRtKwiCZ9
	 LZBZKB5ROuLdtWhA1YkCibw0fAjN19XIcRHKV3om897nopyAYrMG/PgEwStKBBkAXMO43
	 zj88JtX4Gj7WKfGfNJ+7lnVOIhNFdvjMsnkpLjc+jB+/it2ph4T4I7SQ4sTkD/E1JZJk8
	 SBl3cxc9qOfvGZWxzx1SA5IrxCkBdNO79oor+peh33XPXZrOiu0Dl/qTHurXtFl0v6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=VqpRxfXT;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=RiDRVBkQ;
	arc=none smtp.remote-ip=195.135.223.131
Received: from smtp-out2.suse.de (smtp-out2.suse.de [195.135.223.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73B3D606A31A
	for <linux-btrfs@vger.kernel.org>; Tue,  1 Dec 2026 07:57:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 73B3D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=VqpRxfXT;
	dkim=pass (1024-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=RiDRVBkQ
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out2.suse.de (Postfix) with ESMTPS id DEB061F7C2
	for <linux-btrfs@vger.kernel.org>; Tue,  1 Dec 2026 07:57:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=susede1;
	t=1796111853; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=V4+siMohk1KgypJdKCxAQM5rriYgzJM/RJ3kDBB9Rx8=;
	b=VqpRxfXTCUWyvAafwxvgZc4GXIlVqEZyKKyJzr6GIsA7T3uO2mB3A2NvT5fnDoiwNeO0t0
	LWl5kjZuh0NbW5W33H2u7tZcZ2YSJ81maD7VHc1b9gatypkmaw8sKZjFaI6iHbd1sEPwyM
	t07dZYt7MiIkFX3E7aRLCQ14cCFiXl4=
Authentication-Results: smtp-out2.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=susede1;
	t=1796111852; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=V4+siMohk1KgypJdKCxAQM5rriYgzJM/RJ3kDBB9Rx8=;
	b=RiDRVBkQlDOrYCOyneeJQCCVc+7KW8UqMcDBBDxHXWOsBvjPboz0IXTvpv7ZnyozP6GfCb
	z3X28L74bctUn3wsbGxv6KrRYK77109IsRv2jboHwT7y+itTwx8fi4yfxnDiyegFAXr78J
	QKyIfqSuakCV1xp7+sQ6r2iA7vV8VUw=
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id C0E27134E9
	for <linux-btrfs@vger.kernel.org>; Tue,  1 Dec 2026 07:57:31 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id WbkGJ9h9DmsnMgAAD6G6ig:T12
	(envelope-from <wqu@suse.com>)
	for <linux-btrfs@vger.kernel.org>; Tue, 01 Dec 2026 07:57:31 +0000
From: Qu Wenruo <wqu@suse.com>
To: linux-btrfs@vger.kernel.org
Subject: [PATCH 11/15] btrfs-progs: rust: print_tree: add extent and block group tree items
Date: Tue,  1 Dec 2026 18:26:46 +1030
Message-ID: <d061f177e1f62210617c0b20c7ddd528e49e97e2.1796111695.git.wqu@suse.com>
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
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_GOOD(-0.10)[text/plain];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	ARC_NA(0.00)[];
	DKIM_SIGNED(0.00)[suse.com:s=susede1];
	RCPT_COUNT_ONE(0.00)[1];
	RCVD_TLS_ALL(0.00)[];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	PREVIOUSLY_DELIVERED(0.00)[linux-btrfs@vger.kernel.org];
	FROM_HAS_DN(0.00)[];
	MIME_TRACE(0.00)[0:+];
	FROM_EQ_ENVFROM(0.00)[];
	TO_DN_NONE(0.00)[];
	RCVD_COUNT_TWO(0.00)[2];
	DBL_BLOCKED_OPENRESOLVER(0.00)[imap1.dmz-prg2.suse.org:helo,print_tree.rs:url]
X-Spam-Score: -11.80

Implement printing functions in print_tree.rs for items that reside
in the extent tree and block group tree:
- BLOCK_GROUP_ITEM: print_block_group_item()
- EXTENT_ITEM and METADATA_ITEM: print_extent_item() (with tree block
  info, skinny metadata level, and inline backrefs)
- Inline & standalone backref items:
  - TREE_BLOCK_REF
  - SHARED_BLOCK_REF
  - EXTENT_DATA_REF: print_extent_data_ref() (with hash_extent_data_ref)
  - SHARED_DATA_REF: print_shared_data_ref()
  - EXTENT_OWNER_REF: print_extent_owner_ref()
---
 rust/src/print_tree.rs | 212 ++++++++++++++++++++++++++++++++++++++++-
 1 file changed, 207 insertions(+), 5 deletions(-)

diff --git a/rust/src/print_tree.rs b/rust/src/print_tree.rs
index 674ce6c23087..91abdcb208e3 100644
--- a/rust/src/print_tree.rs
+++ b/rust/src/print_tree.rs
@@ -7,13 +7,14 @@ use chrono::{DateTime, Local};
 
 use btrfs_rs::disk::block::{item_data, View};
 use btrfs_rs::disk::consts::{
-    backref_rev, block_group, compat_ro, compress_type, file_extent_type, file_type, header_flag,
-    incompat, inode_flag, limits, magic, objectid, root_flag, super_flag,
+    backref_rev, block_group, compat_ro, compress_type, extent_flag, file_extent_type, file_type,
+    header_flag, incompat, inode_flag, limits, magic, objectid, root_flag, super_flag,
 };
 use btrfs_rs::disk::{
-    csum, Chunk, DevItem, DirItem, DirLogItem, DiskKey, FileExtentItem, Header, InodeExtref,
-    InodeItem, InodeRef, KeyPtr, KeyType, RootBackup, RootItem, RootRef, Stripe, SuperBlock,
-    Timespec, LEGACY_ROOT_ITEM_SIZE,
+    csum, BlockGroupItem, Chunk, DevItem, DirItem, DirLogItem, DiskKey, ExtentDataRef,
+    ExtentInlineRef, ExtentItem, ExtentOwnerRef, FileExtentItem, Header, InodeExtref, InodeItem,
+    InodeRef, KeyPtr, KeyType, RootBackup, RootItem, RootRef, SharedDataRef, Stripe, SuperBlock,
+    Timespec, TreeBlockInfo, LEGACY_ROOT_ITEM_SIZE,
 };
 use btrfs_rs::fs::Fs;
 use zerocopy::{FromBytes, FromZeros, IntoBytes};
@@ -653,6 +654,163 @@ pub fn print_root_ref(out: &mut impl Write, data: &[u8], tag: &str) -> io::Resul
     writeln!(out)
 }
 
+/// `print_block_group_item()`
+pub fn print_block_group_item(out: &mut impl Write, data: &[u8]) -> io::Result<()> {
+    let Ok((bgi, _)) = BlockGroupItem::ref_from_prefix(data) else {
+        return writeln!(out, "\t\tblock group item invalid");
+    };
+    let flags_str = bg_flags_to_str(bgi.flags.get());
+    writeln!(
+        out,
+        "\t\tblock group used {} chunk_objectid {} flags {flags_str}",
+        bgi.used.get(),
+        bgi.chunk_objectid.get()
+    )
+}
+
+fn hash_extent_data_ref(root_objectid: u64, owner: u64, offset: u64) -> u64 {
+    let high_crc = crc32c::crc32c(&root_objectid.to_le_bytes());
+    let low_crc = crc32c::crc32c(&owner.to_le_bytes());
+    let low_crc = crc32c::crc32c_append(low_crc, &offset.to_le_bytes());
+    ((high_crc as u64) << 31) ^ (low_crc as u64)
+}
+
+fn extent_flags_to_str(flags: u64) -> String {
+    let mut parts = Vec::new();
+    if flags & extent_flag::DATA != 0 {
+        parts.push("DATA");
+    }
+    if flags & extent_flag::TREE_BLOCK != 0 {
+        parts.push("TREE_BLOCK");
+    }
+    if flags & extent_flag::FULL_BACKREF != 0 {
+        parts.push("FULL_BACKREF");
+    }
+    parts.join("|")
+}
+
+/// `print_extent_item()` for `EXTENT_ITEM` and `METADATA_ITEM`.
+pub fn print_extent_item(out: &mut impl Write, key: &DiskKey, data: &[u8]) -> io::Result<()> {
+    let Ok((ei, rest)) = ExtentItem::ref_from_prefix(data) else {
+        return writeln!(out, "\t\textent item invalid");
+    };
+    let flags = ei.flags.get();
+    let flags_str = extent_flags_to_str(flags);
+    writeln!(
+        out,
+        "\t\trefs {} gen {} flags {flags_str}",
+        ei.refs.get(),
+        ei.generation.get()
+    )?;
+
+    let is_metadata = KeyType(key.r#type) == KeyType::METADATA_ITEM;
+    let mut offset = 0;
+    if flags & extent_flag::TREE_BLOCK != 0 && !is_metadata {
+        if let Ok((info, _)) = TreeBlockInfo::ref_from_prefix(rest) {
+            write!(out, "\t\ttree block ")?;
+            print_key(out, &info.key)?;
+            writeln!(out, " level {}", info.level)?;
+            offset += size_of::<TreeBlockInfo>();
+        }
+    } else if is_metadata {
+        writeln!(out, "\t\ttree block skinny level {}", key.offset.get())?;
+    }
+
+    let inline_data = &rest[offset..];
+    let mut cur = 0;
+    while cur < inline_data.len() {
+        let Ok((iref, inline_rest)) = ExtentInlineRef::ref_from_prefix(&inline_data[cur..]) else {
+            break;
+        };
+        let iref_type = iref.r#type;
+        let iref_offset = iref.offset.get();
+        match KeyType(iref_type) {
+            KeyType::TREE_BLOCK_REF => {
+                let owner = objectid_string(iref_offset, KeyType(0));
+                writeln!(
+                    out,
+                    "\t\t({iref_type} 0x{iref_offset:x}) tree block backref root {owner}"
+                )?;
+                cur += size_of::<ExtentInlineRef>();
+            }
+            KeyType::SHARED_BLOCK_REF => {
+                writeln!(
+                    out,
+                    "\t\t({iref_type} 0x{iref_offset:x}) shared block backref parent {iref_offset}"
+                )?;
+                cur += size_of::<ExtentInlineRef>();
+            }
+            KeyType::EXTENT_DATA_REF => {
+                let Ok((dref, _)) = ExtentDataRef::ref_from_prefix(&inline_data[cur + 1..]) else {
+                    break;
+                };
+                let root = dref.root.get();
+                let objid = dref.objectid.get();
+                let off = dref.offset.get();
+                let seq = hash_extent_data_ref(root, objid, off);
+                let root_str = objectid_string(root, KeyType(0));
+                writeln!(
+                    out,
+                    "\t\t({iref_type} 0x{seq:x}) extent data backref root {root_str} objectid {objid} offset {off} count {}",
+                    dref.count.get()
+                )?;
+                cur += 1 + size_of::<ExtentDataRef>();
+            }
+            KeyType::SHARED_DATA_REF => {
+                let Ok((sref, _)) = SharedDataRef::ref_from_prefix(inline_rest) else {
+                    break;
+                };
+                writeln!(
+                    out,
+                    "\t\t({iref_type} 0x{iref_offset:x}) shared data backref parent {iref_offset} count {}",
+                    sref.count.get()
+                )?;
+                cur += size_of::<ExtentInlineRef>() + size_of::<SharedDataRef>();
+            }
+            KeyType::EXTENT_OWNER_REF => {
+                writeln!(
+                    out,
+                    "\t\t({iref_type} 0x{iref_offset:x}) extent owner root {iref_offset}"
+                )?;
+                cur += size_of::<ExtentInlineRef>();
+            }
+            _ => break,
+        }
+    }
+    Ok(())
+}
+
+/// `print_extent_data_ref()`
+pub fn print_extent_data_ref(out: &mut impl Write, data: &[u8]) -> io::Result<()> {
+    let Ok((dref, _)) = ExtentDataRef::ref_from_prefix(data) else {
+        return writeln!(out, "\t\textent data ref invalid");
+    };
+    let root_str = objectid_string(dref.root.get(), KeyType(0));
+    writeln!(
+        out,
+        "\t\textent data backref root {root_str} objectid {} offset {} count {}",
+        dref.objectid.get(),
+        dref.offset.get(),
+        dref.count.get()
+    )
+}
+
+/// `print_shared_data_ref()`
+pub fn print_shared_data_ref(out: &mut impl Write, data: &[u8]) -> io::Result<()> {
+    let Ok((sref, _)) = SharedDataRef::ref_from_prefix(data) else {
+        return writeln!(out, "\t\tshared data ref invalid");
+    };
+    writeln!(out, "\t\tshared data backref count {}", sref.count.get())
+}
+
+/// `print_extent_owner_ref()`
+pub fn print_extent_owner_ref(out: &mut impl Write, data: &[u8]) -> io::Result<()> {
+    let Ok((oref, _)) = ExtentOwnerRef::ref_from_prefix(data) else {
+        return writeln!(out, "\t\textent owner ref invalid");
+    };
+    writeln!(out, "\t\textent owner root {}", oref.root_id.get())
+}
+
 /// `btrfs_print_tree()` / `__btrfs_print_leaf()` for a leaf.
 pub fn print_leaf(out: &mut impl Write, fs: &Fs, view: &View<'_>) -> io::Result<()> {
     let View::Leaf {
@@ -705,6 +863,16 @@ pub fn print_leaf(out: &mut impl Write, fs: &Fs, view: &View<'_>) -> io::Result<
             KeyType::ROOT_REF => print_root_ref(out, item_payload, "ref")?,
             KeyType::ROOT_BACKREF => print_root_ref(out, item_payload, "backref")?,
             KeyType::ORPHAN_ITEM => writeln!(out, "\t\torphan item")?,
+            KeyType::BLOCK_GROUP_ITEM => print_block_group_item(out, item_payload)?,
+            KeyType::EXTENT_ITEM | KeyType::METADATA_ITEM => {
+                print_extent_item(out, &item.key, item_payload)?;
+            }
+            KeyType::TREE_BLOCK_REF => writeln!(out, "\t\ttree block backref")?,
+            KeyType::SHARED_BLOCK_REF => writeln!(out, "\t\tshared block backref")?,
+            KeyType::EXTENT_DATA_REF => print_extent_data_ref(out, item_payload)?,
+            KeyType::SHARED_DATA_REF => print_shared_data_ref(out, item_payload)?,
+            KeyType::EXTENT_OWNER_REF => print_extent_owner_ref(out, item_payload)?,
+            KeyType::EXTENT_REF_V0 => writeln!(out, "\t\textent ref v0 (deprecated)")?,
             _ => {}
         }
     }
@@ -1425,4 +1593,38 @@ mod tests {
         let s = String::from_utf8(out).unwrap();
         assert!(s.contains("root ref key dirid 256 sequence 1 name subvol_1"));
     }
+
+    #[test]
+    fn print_extent_tree_items() {
+        let mut out = Vec::new();
+        let mut bgi = BlockGroupItem::new_zeroed();
+        bgi.used = (SZ_1M as u64).into();
+        bgi.chunk_objectid = 256.into();
+        bgi.flags = block_group::METADATA.into();
+        print_block_group_item(&mut out, bgi.as_bytes()).unwrap();
+        let s = String::from_utf8(out).unwrap();
+        assert!(s.contains("block group used 1048576 chunk_objectid 256 flags METADATA"));
+
+        let mut out = Vec::new();
+        let key = DiskKey {
+            objectid: (SZ_1M as u64).into(),
+            r#type: KeyType::METADATA_ITEM.0,
+            offset: 0.into(),
+        };
+        let mut ei = ExtentItem::new_zeroed();
+        ei.refs = 1.into();
+        ei.generation = 5.into();
+        ei.flags = (extent_flag::TREE_BLOCK | extent_flag::FULL_BACKREF).into();
+        let mut ei_bytes = ei.as_bytes().to_vec();
+        let mut iref = ExtentInlineRef::new_zeroed();
+        iref.r#type = KeyType::TREE_BLOCK_REF.0;
+        iref.offset = objectid::FS_TREE.into();
+        ei_bytes.extend_from_slice(iref.as_bytes());
+
+        print_extent_item(&mut out, &key, &ei_bytes).unwrap();
+        let s = String::from_utf8(out).unwrap();
+        assert!(s.contains("refs 1 gen 5 flags TREE_BLOCK|FULL_BACKREF"));
+        assert!(s.contains("tree block skinny level 0"));
+        assert!(s.contains("tree block backref root FS_TREE"));
+    }
 }
-- 
2.56.1

