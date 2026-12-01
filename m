Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796111853;
	b=Txs0aHqdiR5Gls2bRhfPjmpDZLJ6U58CrXYybY8JE79wmxnvHH1uwNkHAyMnll+Bhphc
	 FEfRfWmFy0iiE8IJ+CLMaI/EePuNXzwsnDOIvBQB1Qula2LyLuVZUA5rwhZ9bsAdHUGNm
	 +X57cjGbDzm+C/G0UTPIwGB75R1b/ZNbtjQyN38b3uKheTFY+nSbpBYAj1XRUcv1dYWG6
	 HXYgJlqKSWw8hPRpkOZWlZKYwRJ/VThTtFRUiR5iZoAdxQPu4cpwsxk94ycTVkXKXIlPA
	 SG1aCCllpFmHyY5kk+ganYrX6Q0PAccGu/qmueUeYgktxLarBD98YKb0FPPRozdNu1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796111853;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:Received:
	 Received:From:To:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding:X-Spam-Flag:
	 X-Spam-Level:X-Spamd-Result:X-Spam-Score;
	bh=lGXvKi77esFMw+hH6zaq2OVb8LGwSsedx17PgmgUuQY=;
	b=i3yGua/kXTa5S0J9kJGCQ0z8fgS2HRN7NfpDtYPWbWv6hdPi77rISKhY37qFNssRO5NK
	 HpInAj520xw/8wev6iiyDjnMPdceUkgSIhXIwFfczt31jxDq5uXzm9eqjuQV5QE0qpra7
	 fPeXa1io62RbJWctgR43+ro1MBv37C1y+DT7Sfa0d4HDGBEFeQjtfzmyPV8GnA8Vl5n5F
	 alXGVrrovJ1mQTSpCGmqhyQfLBjRq7hkQ8raOg5ngld0yINt4aFpSoS7dd4EaAfsyI4Dj
	 iSs+omW+FxioRFQJMGNHsK5qUzrrjhUpVyxhhtGfWdkewf1e4M84RlaaTykUozFnuxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b="ElM/ejIi";
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b="ElM/ejIi";
	arc=none smtp.remote-ip=195.135.223.131
Received: from smtp-out2.suse.de (smtp-out2.suse.de [195.135.223.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B30A6606A331
	for <linux-btrfs@vger.kernel.org>; Tue,  1 Dec 2026 07:57:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B30A6606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=ElM/ejIi;
	dkim=pass (1024-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=ElM/ejIi
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out2.suse.de (Postfix) with ESMTPS id 4604E1F78A
	for <linux-btrfs@vger.kernel.org>; Tue,  1 Dec 2026 07:57:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=susede1;
	t=1796111851; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=lGXvKi77esFMw+hH6zaq2OVb8LGwSsedx17PgmgUuQY=;
	b=ElM/ejIiyra7DnyecJvYR2ixMlBvo1Zwi6VyxtakFgSDNgW1Al0F8UutBhM2vdFu+T4kvR
	FeHvPp5Tri5tFti6rJ+i2bF9C5ocM4+JKi3HEajU0r5YdotwHGnH+QvEuP+kSgbSUVHQv7
	q0foi4z2PQ4MkglIBIZ5JF+CyQmRjPI=
Authentication-Results: smtp-out2.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=susede1;
	t=1796111851; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=lGXvKi77esFMw+hH6zaq2OVb8LGwSsedx17PgmgUuQY=;
	b=ElM/ejIiyra7DnyecJvYR2ixMlBvo1Zwi6VyxtakFgSDNgW1Al0F8UutBhM2vdFu+T4kvR
	FeHvPp5Tri5tFti6rJ+i2bF9C5ocM4+JKi3HEajU0r5YdotwHGnH+QvEuP+kSgbSUVHQv7
	q0foi4z2PQ4MkglIBIZ5JF+CyQmRjPI=
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 28D3113505
	for <linux-btrfs@vger.kernel.org>; Tue,  1 Dec 2026 07:57:29 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id WbkGJ9h9DmsnMgAAD6G6ig:T11
	(envelope-from <wqu@suse.com>)
	for <linux-btrfs@vger.kernel.org>; Tue, 01 Dec 2026 07:57:29 +0000
From: Qu Wenruo <wqu@suse.com>
To: linux-btrfs@vger.kernel.org
Subject: [PATCH 10/15] btrfs-progs: rust: print_tree: add root tree items
Date: Tue,  1 Dec 2026 18:26:45 +1030
Message-ID: <96ab3025777e1f4503caf8f6f4d0cdb036ded010.1796111695.git.wqu@suse.com>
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
	RCPT_COUNT_ONE(0.00)[1];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	ARC_NA(0.00)[];
	DKIM_SIGNED(0.00)[suse.com:s=susede1];
	DBL_BLOCKED_OPENRESOLVER(0.00)[imap1.dmz-prg2.suse.org:helo,print_tree.rs:url];
	FROM_EQ_ENVFROM(0.00)[];
	FROM_HAS_DN(0.00)[];
	MIME_TRACE(0.00)[0:+];
	RCVD_COUNT_TWO(0.00)[2];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	TO_DN_NONE(0.00)[];
	PREVIOUSLY_DELIVERED(0.00)[linux-btrfs@vger.kernel.org];
	RCVD_TLS_ALL(0.00)[]
X-Spam-Score: -11.80

Implement printing functions in print_tree.rs for items that reside
in the root tree:
- ROOT_ITEM: print_root_item() (with legacy size support, drop_progress, UUIDs, timespecs)
- ROOT_REF / ROOT_BACKREF: print_root_ref()
- ORPHAN_ITEM: print orphan item marker
---
 rust/src/print_tree.rs | 128 ++++++++++++++++++++++++++++++++++++++++-
 1 file changed, 125 insertions(+), 3 deletions(-)

diff --git a/rust/src/print_tree.rs b/rust/src/print_tree.rs
index fc6a6bd8507f..674ce6c23087 100644
--- a/rust/src/print_tree.rs
+++ b/rust/src/print_tree.rs
@@ -8,14 +8,15 @@ use chrono::{DateTime, Local};
 use btrfs_rs::disk::block::{item_data, View};
 use btrfs_rs::disk::consts::{
     backref_rev, block_group, compat_ro, compress_type, file_extent_type, file_type, header_flag,
-    incompat, inode_flag, limits, magic, objectid, super_flag,
+    incompat, inode_flag, limits, magic, objectid, root_flag, super_flag,
 };
 use btrfs_rs::disk::{
     csum, Chunk, DevItem, DirItem, DirLogItem, DiskKey, FileExtentItem, Header, InodeExtref,
-    InodeItem, InodeRef, KeyPtr, KeyType, RootBackup, Stripe, SuperBlock, Timespec,
+    InodeItem, InodeRef, KeyPtr, KeyType, RootBackup, RootItem, RootRef, Stripe, SuperBlock,
+    Timespec, LEGACY_ROOT_ITEM_SIZE,
 };
 use btrfs_rs::fs::Fs;
-use zerocopy::{FromBytes, IntoBytes};
+use zerocopy::{FromBytes, FromZeros, IntoBytes};
 
 use crate::messages::error_flushing;
 use crate::util::uuid_unparse;
@@ -564,6 +565,94 @@ pub fn print_dir_log_item(out: &mut impl Write, data: &[u8]) -> io::Result<()> {
     writeln!(out, "\t\tdir log end {}", dlog.end.get())
 }
 
+fn root_flags_to_str(flags: u64) -> String {
+    if flags & root_flag::SUBVOL_RDONLY != 0 {
+        "RDONLY".to_string()
+    } else {
+        "none".to_string()
+    }
+}
+
+/// `print_root_item()`
+pub fn print_root_item(out: &mut impl Write, data: &[u8]) -> io::Result<()> {
+    if data.len() < LEGACY_ROOT_ITEM_SIZE {
+        return writeln!(out, "\t\tbad root item size, skipping");
+    }
+
+    let mut ri = RootItem::new_zeroed();
+    let copy_len = data.len().min(size_of::<RootItem>());
+    ri.as_mut_bytes()[..copy_len].copy_from_slice(&data[..copy_len]);
+
+    let flags_str = root_flags_to_str(ri.flags.get());
+    writeln!(
+        out,
+        "\t\tgeneration {} root_dirid {} bytenr {} byte_limit {} bytes_used {}",
+        ri.generation.get(),
+        ri.root_dirid.get(),
+        ri.bytenr.get(),
+        ri.byte_limit.get(),
+        ri.bytes_used.get()
+    )?;
+    writeln!(
+        out,
+        "\t\tlast_snapshot {} flags 0x{:x}({flags_str}) refs {}",
+        ri.last_snapshot.get(),
+        ri.flags.get(),
+        ri.refs.get()
+    )?;
+    write!(out, "\t\tdrop_progress ")?;
+    print_key(out, &ri.drop_progress)?;
+    writeln!(out, " drop_level {}", ri.drop_level)?;
+
+    if data.len() < size_of::<RootItem>() {
+        writeln!(out, "\t\tlevel {}", ri.level)?;
+        return Ok(());
+    }
+
+    writeln!(
+        out,
+        "\t\tlevel {} generation_v2 {}",
+        ri.level,
+        ri.generation_v2.get()
+    )?;
+
+    if ri.generation.get() == ri.generation_v2.get() {
+        writeln!(out, "\t\tuuid {}", uuid_unparse(&ri.uuid))?;
+        writeln!(out, "\t\tparent_uuid {}", uuid_unparse(&ri.parent_uuid))?;
+        writeln!(out, "\t\treceived_uuid {}", uuid_unparse(&ri.received_uuid))?;
+        writeln!(
+            out,
+            "\t\tctransid {} otransid {} stransid {} rtransid {}",
+            ri.ctransid.get(),
+            ri.otransid.get(),
+            ri.stransid.get(),
+            ri.rtransid.get()
+        )?;
+        print_timespec(out, "\t\tctime ", &ri.ctime)?;
+        print_timespec(out, "\t\totime ", &ri.otime)?;
+        print_timespec(out, "\t\tstime ", &ri.stime)?;
+        print_timespec(out, "\t\trtime ", &ri.rtime)?;
+    }
+    Ok(())
+}
+
+/// `print_root_ref()`
+pub fn print_root_ref(out: &mut impl Write, data: &[u8], tag: &str) -> io::Result<()> {
+    let Ok((ref_item, rest)) = RootRef::ref_from_prefix(data) else {
+        return writeln!(out, "\t\troot {tag} invalid");
+    };
+    let name_len = ref_item.name_len.get() as usize;
+    let name = rest.get(..name_len).unwrap_or(&[]);
+    write!(
+        out,
+        "\t\troot {tag} key dirid {} sequence {} name ",
+        ref_item.dirid.get(),
+        ref_item.sequence.get()
+    )?;
+    print_escaped_name(out, name)?;
+    writeln!(out)
+}
+
 /// `btrfs_print_tree()` / `__btrfs_print_leaf()` for a leaf.
 pub fn print_leaf(out: &mut impl Write, fs: &Fs, view: &View<'_>) -> io::Result<()> {
     let View::Leaf {
@@ -612,6 +701,10 @@ pub fn print_leaf(out: &mut impl Write, fs: &Fs, view: &View<'_>) -> io::Result<
             KeyType::DIR_LOG_ITEM | KeyType::DIR_LOG_INDEX => {
                 print_dir_log_item(out, item_payload)?;
             }
+            KeyType::ROOT_ITEM => print_root_item(out, item_payload)?,
+            KeyType::ROOT_REF => print_root_ref(out, item_payload, "ref")?,
+            KeyType::ROOT_BACKREF => print_root_ref(out, item_payload, "backref")?,
+            KeyType::ORPHAN_ITEM => writeln!(out, "\t\torphan item")?,
             _ => {}
         }
     }
@@ -1303,4 +1396,33 @@ mod tests {
         assert!(s.contains("generation 5 type 1 (regular)"));
         assert!(s.contains("extent data disk byte 1048576 nr 4096"));
     }
+
+    #[test]
+    fn print_root_tree_items() {
+        let mut out = Vec::new();
+        let mut ri = RootItem::new_zeroed();
+        ri.generation = 1.into();
+        ri.generation_v2 = 1.into();
+        ri.bytenr = (SZ_1M as u64).into();
+        ri.level = 0;
+        ri.flags = root_flag::SUBVOL_RDONLY.into();
+        ri.uuid = [0x55; 16];
+        print_root_item(&mut out, ri.as_bytes()).unwrap();
+        let s = String::from_utf8(out).unwrap();
+        assert!(s.contains("generation 1 root_dirid 0 bytenr 1048576"));
+        assert!(s.contains("flags 0x1(RDONLY)"));
+        assert!(s.contains("level 0 generation_v2 1"));
+        assert!(s.contains("uuid 55555555-5555-5555-5555-555555555555"));
+
+        let mut out = Vec::new();
+        let mut rr = RootRef::new_zeroed();
+        rr.dirid = 256.into();
+        rr.sequence = 1.into();
+        rr.name_len = 8.into();
+        let mut rr_bytes = rr.as_bytes().to_vec();
+        rr_bytes.extend_from_slice(b"subvol_1");
+        print_root_ref(&mut out, &rr_bytes, "ref").unwrap();
+        let s = String::from_utf8(out).unwrap();
+        assert!(s.contains("root ref key dirid 256 sequence 1 name subvol_1"));
+    }
 }
-- 
2.56.1

