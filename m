Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796111856;
	b=gEw+kTpM+MBafQkrYPrCd2zzaGY7CaZHXueXyhERBZhnmSkLIOPq6CvJK8So2rbtwCk7
	 T6sY0zp2BrJCfdiGU9fCasta8XCKYG6vCXkfSkMi3+2UQsW5xm5eoVDL1t0c2Gv8snzvL
	 EipoBDHN8ElscxMinxBh7SVkKesMDOgU/8bhFja/gNF5jlH0u3BE+9V0y8OxzvdOr63ie
	 pkZpbYOXpEV7gpx1JgpZLvvquE02uM3jtJsWX9ywzdzrtsz6thWx8QRZsEB3QC2OpCR/i
	 mDZUIxjXqvlzvHq6EV8Vso5FlwS0XV7+ezQbQRGnMVQIvO6RgS60ZPwcj8zOp6sQpkw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796111856;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:Received:
	 Received:From:To:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding:X-Spam-Flag:
	 X-Spam-Level:X-Spamd-Result:X-Spam-Score;
	bh=yLtF+oa79DOGu95TWH92+X4ElQQVYpuN4d5KqMovzKo=;
	b=gLaZD755Wh6USq22B8Kn0IPvJQmYvxu2rJqYKtWRc2cKtVMXyS44deoRhNmB7L0liD5J
	 8wGxGTg3rbLoxa+J4NUE/dUyUjucDF+eDxpqfE0/YucGWai9q63RSqLc1+MU9RKgxH3Ul
	 ywctmO0/FWIW8/eYL9MRny3gZA+VLRKGkm1tDpNlj+nUMTE/V2GcsZzMvVD43AODQoOnV
	 hPm3Puu/ibORc/gXr49Cag+IlXCmOGMpI+ig5a3oCWIWdYBdKs4NCRetMC7T154Xrqvzk
	 zasjuUwdGj2UafLP7cHhqs2M3CvEglCpixCDd4GiWrc1xpEAEZvojmjIC3Vyp4HnywQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=FHTiTGqM;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=FHTiTGqM;
	arc=none smtp.remote-ip=195.135.223.131
Received: from smtp-out2.suse.de (smtp-out2.suse.de [195.135.223.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 155CB606A327
	for <linux-btrfs@vger.kernel.org>; Tue,  1 Dec 2026 07:57:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 155CB606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=FHTiTGqM;
	dkim=pass (1024-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=FHTiTGqM
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out2.suse.de (Postfix) with ESMTPS id 810521F78A
	for <linux-btrfs@vger.kernel.org>; Tue,  1 Dec 2026 07:57:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=susede1;
	t=1796111854; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=yLtF+oa79DOGu95TWH92+X4ElQQVYpuN4d5KqMovzKo=;
	b=FHTiTGqM/Rz9irxNxfanvQtYJaAfi3QA0Z+YSe89JCj3kjGhMJ0Ln7/lK+9uJl7xP2JFew
	43hkBcv+iNmIuNYmHCuhmHvpF9Bp7QF02fAIOdu8do9Drf1dx+z4p9/qPV8JlqHes4uBd+
	H+yjCEP5do91mZTwTX1rwe/66hXKeT0=
Authentication-Results: smtp-out2.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=susede1;
	t=1796111854; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=yLtF+oa79DOGu95TWH92+X4ElQQVYpuN4d5KqMovzKo=;
	b=FHTiTGqM/Rz9irxNxfanvQtYJaAfi3QA0Z+YSe89JCj3kjGhMJ0Ln7/lK+9uJl7xP2JFew
	43hkBcv+iNmIuNYmHCuhmHvpF9Bp7QF02fAIOdu8do9Drf1dx+z4p9/qPV8JlqHes4uBd+
	H+yjCEP5do91mZTwTX1rwe/66hXKeT0=
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 639BB13505
	for <linux-btrfs@vger.kernel.org>; Tue,  1 Dec 2026 07:57:33 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id WbkGJ9h9DmsnMgAAD6G6ig:T13
	(envelope-from <wqu@suse.com>)
	for <linux-btrfs@vger.kernel.org>; Tue, 01 Dec 2026 07:57:33 +0000
From: Qu Wenruo <wqu@suse.com>
To: linux-btrfs@vger.kernel.org
Subject: [PATCH 12/15] btrfs-progs: rust: print_tree: add remaining tree items
Date: Tue,  1 Dec 2026 18:26:47 +1030
Message-ID: <0b017dc1ddb60cc203304bde9f0de7674f8a17c7.1796111695.git.wqu@suse.com>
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

Implement printing functions in print_tree.rs for remaining tree items:
- CSUM_TREE: print_csum_item()
- FREE_SPACE_TREE: print_free_space_info(), print_free_space_header(),
  free space extent and bitmap markers
- DEV_TREE: print_dev_extent()
- UUID_TREE: print_uuid_item() (UUID_KEY_SUBVOL, UUID_KEY_RECEIVED_SUBVOL)
- QGROUP_TREE: print_qgroup_status(), print_qgroup_info(), print_qgroup_limit()
- RAID_STRIPE_TREE: print_raid_stride()
---
 rust/src/print_tree.rs | 204 ++++++++++++++++++++++++++++++++++++++++-
 1 file changed, 200 insertions(+), 4 deletions(-)

diff --git a/rust/src/print_tree.rs b/rust/src/print_tree.rs
index 91abdcb208e3..fe7c4eb1acbb 100644
--- a/rust/src/print_tree.rs
+++ b/rust/src/print_tree.rs
@@ -11,10 +11,11 @@ use btrfs_rs::disk::consts::{
     header_flag, incompat, inode_flag, limits, magic, objectid, root_flag, super_flag,
 };
 use btrfs_rs::disk::{
-    csum, BlockGroupItem, Chunk, DevItem, DirItem, DirLogItem, DiskKey, ExtentDataRef,
-    ExtentInlineRef, ExtentItem, ExtentOwnerRef, FileExtentItem, Header, InodeExtref, InodeItem,
-    InodeRef, KeyPtr, KeyType, RootBackup, RootItem, RootRef, SharedDataRef, Stripe, SuperBlock,
-    Timespec, TreeBlockInfo, LEGACY_ROOT_ITEM_SIZE,
+    csum, BlockGroupItem, Chunk, DevExtent, DevItem, DirItem, DirLogItem, DiskKey, ExtentDataRef,
+    ExtentInlineRef, ExtentItem, ExtentOwnerRef, FileExtentItem, FreeSpaceHeader, FreeSpaceInfo,
+    Header, InodeExtref, InodeItem, InodeRef, KeyPtr, KeyType, Le64, QgroupInfoItem,
+    QgroupLimitItem, QgroupStatusItem, RaidStride, RootBackup, RootItem, RootRef, SharedDataRef,
+    Stripe, SuperBlock, Timespec, TreeBlockInfo, LEGACY_ROOT_ITEM_SIZE,
 };
 use btrfs_rs::fs::Fs;
 use zerocopy::{FromBytes, FromZeros, IntoBytes};
@@ -811,6 +812,138 @@ pub fn print_extent_owner_ref(out: &mut impl Write, data: &[u8]) -> io::Result<(
     writeln!(out, "\t\textent owner root {}", oref.root_id.get())
 }
 
+/// `print_csum_item()`
+pub fn print_csum_item(out: &mut impl Write, fs: &Fs, offset: u64, data: &[u8]) -> io::Result<()> {
+    let csum_size = if fs.csum_size == 0 { 4 } else { fs.csum_size };
+    let length = (data.len() / csum_size) as u64 * fs.sectorsize as u64;
+    writeln!(out, "\t\trange start {offset} length {length}")
+}
+
+/// `print_free_space_info()`
+pub fn print_free_space_info(out: &mut impl Write, data: &[u8]) -> io::Result<()> {
+    let Ok((info, _)) = FreeSpaceInfo::ref_from_prefix(data) else {
+        return writeln!(out, "\t\tfree space info invalid");
+    };
+    writeln!(
+        out,
+        "\t\tfree space info extent count {} flags {}",
+        info.extent_count.get(),
+        info.flags.get()
+    )
+}
+
+/// `print_free_space_header()`
+pub fn print_free_space_header(out: &mut impl Write, data: &[u8]) -> io::Result<()> {
+    let Ok((fsh, _)) = FreeSpaceHeader::ref_from_prefix(data) else {
+        return writeln!(out, "\t\tfree space header invalid");
+    };
+    write!(out, "\t\tlocation ")?;
+    print_key(out, &fsh.location)?;
+    writeln!(out)?;
+    writeln!(
+        out,
+        "\t\tcache generation {} entries {} bitmaps {}",
+        fsh.generation.get(),
+        fsh.num_entries.get(),
+        fsh.num_bitmaps.get()
+    )
+}
+
+/// `print_dev_extent()`
+pub fn print_dev_extent(out: &mut impl Write, data: &[u8]) -> io::Result<()> {
+    let Ok((de, _)) = DevExtent::ref_from_prefix(data) else {
+        return writeln!(out, "\t\tdev extent invalid");
+    };
+    writeln!(out, "\t\tdev extent chunk_tree {}", de.chunk_tree.get())?;
+    writeln!(
+        out,
+        "\t\tchunk_objectid {} chunk_offset {} length {}",
+        de.chunk_objectid.get(),
+        de.chunk_offset.get(),
+        de.length.get()
+    )
+}
+
+/// `print_uuid_item()`
+pub fn print_uuid_item(out: &mut impl Write, data: &[u8]) -> io::Result<()> {
+    for chunk in data.as_chunks::<{ size_of::<Le64>() }>().0 {
+        if let Ok((subvol_id, _)) = Le64::ref_from_prefix(chunk) {
+            writeln!(out, "\t\tsubvol_id {}", subvol_id.get())?;
+        }
+    }
+    Ok(())
+}
+
+/// `print_qgroup_status()`
+pub fn print_qgroup_status(out: &mut impl Write, data: &[u8]) -> io::Result<()> {
+    let Ok((status, _)) = QgroupStatusItem::ref_from_prefix(data) else {
+        return writeln!(out, "\t\tqgroup status invalid");
+    };
+    writeln!(
+        out,
+        "\t\tversion {} generation {} flags 0x{:x} rescan {}",
+        status.version.get(),
+        status.generation.get(),
+        status.flags.get(),
+        status.rescan.get()
+    )
+}
+
+/// `print_qgroup_info()`
+pub fn print_qgroup_info(out: &mut impl Write, data: &[u8]) -> io::Result<()> {
+    let Ok((info, _)) = QgroupInfoItem::ref_from_prefix(data) else {
+        return writeln!(out, "\t\tqgroup info invalid");
+    };
+    writeln!(out, "\t\tgeneration {}", info.generation.get())?;
+    writeln!(
+        out,
+        "\t\treferenced {} referenced compressed {}",
+        info.rfer.get(),
+        info.rfer_cmpr.get()
+    )?;
+    writeln!(
+        out,
+        "\t\texclusive {} exclusive compressed {}",
+        info.excl.get(),
+        info.excl_cmpr.get()
+    )
+}
+
+/// `print_qgroup_limit()`
+pub fn print_qgroup_limit(out: &mut impl Write, data: &[u8]) -> io::Result<()> {
+    let Ok((lim, _)) = QgroupLimitItem::ref_from_prefix(data) else {
+        return writeln!(out, "\t\tqgroup limit invalid");
+    };
+    writeln!(out, "\t\tflags 0x{:x}", lim.flags.get())?;
+    writeln!(
+        out,
+        "\t\tmax referenced {} max exclusive {}",
+        lim.max_rfer.get(),
+        lim.max_excl.get()
+    )?;
+    writeln!(
+        out,
+        "\t\trsv referenced {} rsv exclusive {}",
+        lim.rsv_rfer.get(),
+        lim.rsv_excl.get()
+    )
+}
+
+/// `print_raid_stride()`
+pub fn print_raid_stride(out: &mut impl Write, data: &[u8]) -> io::Result<()> {
+    for chunk in data.as_chunks::<{ size_of::<RaidStride>() }>().0 {
+        if let Ok((stride, _)) = RaidStride::ref_from_prefix(chunk) {
+            writeln!(
+                out,
+                "\t\tstride devid {} physical {}",
+                stride.devid.get(),
+                stride.physical.get()
+            )?;
+        }
+    }
+    Ok(())
+}
+
 /// `btrfs_print_tree()` / `__btrfs_print_leaf()` for a leaf.
 pub fn print_leaf(out: &mut impl Write, fs: &Fs, view: &View<'_>) -> io::Result<()> {
     let View::Leaf {
@@ -846,6 +979,10 @@ pub fn print_leaf(out: &mut impl Write, fs: &Fs, view: &View<'_>) -> io::Result<
             continue;
         };
 
+        if item.key.r#type == 0 && item.key.objectid.get() == objectid::FREE_SPACE {
+            print_free_space_header(out, item_payload)?;
+        }
+
         match KeyType(item.key.r#type) {
             KeyType::CHUNK_ITEM => print_chunk_item(out, item_payload)?,
             KeyType::DEV_ITEM => print_dev_item(out, item_payload)?,
@@ -873,6 +1010,18 @@ pub fn print_leaf(out: &mut impl Write, fs: &Fs, view: &View<'_>) -> io::Result<
             KeyType::SHARED_DATA_REF => print_shared_data_ref(out, item_payload)?,
             KeyType::EXTENT_OWNER_REF => print_extent_owner_ref(out, item_payload)?,
             KeyType::EXTENT_REF_V0 => writeln!(out, "\t\textent ref v0 (deprecated)")?,
+            KeyType::CSUM_ITEM => print_csum_item(out, fs, item.key.offset.get(), item_payload)?,
+            KeyType::FREE_SPACE_INFO => print_free_space_info(out, item_payload)?,
+            KeyType::FREE_SPACE_EXTENT => writeln!(out, "\t\tfree space extent")?,
+            KeyType::FREE_SPACE_BITMAP => writeln!(out, "\t\tfree space bitmap")?,
+            KeyType::DEV_EXTENT => print_dev_extent(out, item_payload)?,
+            KeyType::UUID_KEY_SUBVOL | KeyType::UUID_KEY_RECEIVED_SUBVOL => {
+                print_uuid_item(out, item_payload)?;
+            }
+            KeyType::QGROUP_STATUS => print_qgroup_status(out, item_payload)?,
+            KeyType::QGROUP_INFO => print_qgroup_info(out, item_payload)?,
+            KeyType::QGROUP_LIMIT => print_qgroup_limit(out, item_payload)?,
+            KeyType::RAID_STRIPE => print_raid_stride(out, item_payload)?,
             _ => {}
         }
     }
@@ -1627,4 +1776,51 @@ mod tests {
         assert!(s.contains("tree block skinny level 0"));
         assert!(s.contains("tree block backref root FS_TREE"));
     }
+
+    #[test]
+    fn print_remaining_tree_items() {
+        let mut sb = SuperBlock::new_zeroed();
+        sb.nodesize = (SZ_16K as u32).into();
+        sb.sectorsize = (SZ_4K as u32).into();
+        sb.magic = magic::BTRFS.into();
+
+        let fs = Fs {
+            superblock: Box::new(sb),
+            devices: Vec::new(),
+            chunks: Default::default(),
+            sectorsize: SZ_4K as u32,
+            nodesize: SZ_16K as u32,
+            csum_type: 0,
+            csum_size: 4,
+            metadata_fsid: [0x22; 16],
+            tree_root: btrfs_rs::fs::Root::default(),
+            chunk_root: btrfs_rs::fs::Root::default(),
+        };
+
+        let mut out = Vec::new();
+        let csum_data = [0u8; 8];
+        print_csum_item(&mut out, &fs, 1048576, &csum_data).unwrap();
+        let s = String::from_utf8(out).unwrap();
+        assert!(s.contains("range start 1048576 length 8192"));
+
+        let mut out = Vec::new();
+        let mut de = DevExtent::new_zeroed();
+        de.chunk_tree = 3.into();
+        de.chunk_objectid = 256.into();
+        de.chunk_offset = 1048576.into();
+        de.length = 2097152.into();
+        print_dev_extent(&mut out, de.as_bytes()).unwrap();
+        let s = String::from_utf8(out).unwrap();
+        assert!(s.contains("dev extent chunk_tree 3"));
+        assert!(s.contains("chunk_objectid 256 chunk_offset 1048576 length 2097152"));
+
+        let mut out = Vec::new();
+        let mut qg = QgroupStatusItem::new_zeroed();
+        qg.version = 1.into();
+        qg.generation = 10.into();
+        qg.flags = 1.into();
+        print_qgroup_status(&mut out, qg.as_bytes()).unwrap();
+        let s = String::from_utf8(out).unwrap();
+        assert!(s.contains("version 1 generation 10 flags 0x1 rescan 0"));
+    }
 }
-- 
2.56.1

