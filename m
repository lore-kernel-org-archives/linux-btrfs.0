Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798474593;
	b=e7eMshi45B+AlF0Yvzh1Uvw90nyEIHz5RpvxWRkqcKa7p+5imepSok33Q1/8/1RAJlPW
	 HEYZFOrXuzkaGKUKvAHzKUHigkNUkDOWbFNquO6poUO2yRqUZLD3WFZD7Nk/bXvI8iqYh
	 74Yl069pr02I5pEg/K6mdAlZ9BkcTwlc6IqXkCHDc9PYHn+auW8wdUzeaP+9vjaHtWz14
	 B8VCSuQgYMrNqQBStbbmTVNBhaF5cQdnbYDE5SSdnv5VKNMq05w8B+SNEwNUBV1N3C9ok
	 UZ03ylKFEJFo/VaK55bm+KOyXMSMk4aP5leSebc91wRSFQ8vFgWvTBY4jIU8aIPFxVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798474593;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Sender:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=cu2EQCi1QKPn4kiPqwX8PPL49TEx1zn+fYTGHbqjeeg=;
	b=fwK94/lVMsbZCegpGYyVaTM39KUScjKWUZ1XsoeRpkcax3CqotWpAG1KTIlN0Jic3p70
	 fSoPFIvqO1xMa4qqCjDoll1Jc1gkzftTKHqSo0Bypf+ISCehE/+iOg48xWGA4EKlR9yGb
	 yz73mV+/9a8C+ClKOM0rN611QxE4tYxwMUpM9JYf9OseZVsfwAS8F71RTua9/O1H5iWH9
	 db/fUgAJWfRwsgi0DDVs40YdcEMchKJi0cnw86kSgpujCwgKBZZXSWoDjRjIeMQ0e1D96
	 1jtar1VPGrkok1MEURbKyXIudy4gliRQ2YZXAy8wwBx8fE/fU9HAn+H05H+x1gpQEaA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dVrCPaqN;
	arc=none smtp.remote-ip=209.85.160.50
Received: from mail-oa1-f50.google.com (mail-oa1-f50.google.com [209.85.160.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A232606A68C
	for <linux-btrfs@vger.kernel.org>; Mon, 28 Dec 2026 16:16:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1A232606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dVrCPaqN
Received: by mail-oa1-f50.google.com with SMTP id 586e51a60fabf-52fcd0a00efso178199fac.1
        for <linux-btrfs@vger.kernel.org>; Mon, 28 Dec 2026 08:16:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798474592; x=1799079392; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:sender:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cu2EQCi1QKPn4kiPqwX8PPL49TEx1zn+fYTGHbqjeeg=;
        b=dVrCPaqNqh0amtwq+TudOHwQk+23Oy7cVMM+7DprQbgMsUueDpWKaT2NG3scajoTCK
         nGkYDukxWhTFS//Da8/CVlP+E2SFW8aMIjsp9uh7RntMs27pVLr/YPo8yOSg9OBxI3z5
         r4jBT+1tMmaq5VYkMvbjSpyO+MVv0LGJg+It5m3/sXu3LakFCV+cWzpVGAPGh3p/xsFd
         ETQ+6s7itjqne/4hX5BSEde922I3UpahH4f1PVYIjKJg3WfX0yj2AScgDWYyU5qDkJQT
         tz2Kk5UuroKwvktloLGc/O4ahNVlEpI1wQLyq6b5sOzB/QIet5UzHaxA/+pwoXz0RR7A
         Agyw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798474592; x=1799079392;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:sender:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cu2EQCi1QKPn4kiPqwX8PPL49TEx1zn+fYTGHbqjeeg=;
        b=olWzcoUDDImYzOVquDvnf6DUKLOkRscEe5fX1f5nmgjNK12XrketBeyzubc+6qkPf2
         8NPPeuaTFttEAptWQSvbKxKsM4ZBSjDzgkpDDGU3rSI+Ev3FhieBc+UEOFmfaGRiIixf
         4g31O5A/VJ5GNhR4ArbYyJsm3ge3HMw9kZYYjibES66fXfqKLIkz9sOBxoFac+JEsfqE
         wvVpfMaOhpLjY/F/x/WXmERCwZA6DPMgl5hnWLn/LgC+o4oqbKZoLy1iyHDsPiLw5ytT
         uvQLIBUFdHiDO2oSs3PAm7MRGG03xnoID+iRqjYuUpbOjLsskbZQNMDUoe5w35sErvCG
         sW8A==
X-Gm-Message-State: AB4q+uHAyKI0hOPLH1xZLzGo1Nx2AukY1U1g1pJLyGqZmghta9ahd+9C
	LP1+0EfckDZ7hv077ZhcmR5pi7ZUI5dQD/r6KTM1tFN8IH+rdE0wrg7LucjCuSjeLS5Edg==
X-Gm-Gg: AZFdTZdtFqQgF9cgYb43pJ1Z33cO7hTQZxniaYKXyhB8UaZpfpDl+cXvwn58mNtlH4p
	cfzSTGW4aOCtLtf4SymJpo5NfseyyATK0rP71dPsSW2wT5fmuuS54ZYeRY0s129Q0wK1dNeFK3D
	cJ5UdvNSFH9SP4nudXtEAvhXV18pwLnG6nPNsTWbxPTqo3p2s46l3Vmc40TOTOsTlnPXMr9ez12
	Pzdinim1x3HLUmccbVcqoarivFRDbOyi/BwvhffpsdjXxnuW8vxaAMAomFlSeiy87oa4wht0Z7M
	PQrFZBYLtrZhca8a51H3XvtUOhkfSp/TrF21VWqcGceOtdL0pTIGEG20FXN7F3tyl3Me0fFrjC3
	QVufa5xcFo9yMXeOqscWfmtLqTVbk7ZOIeS2wNL4+q4dfRcwftF7Lq2Z0pv26w6i/BgnckqCRY9
	zhk1BPxE8MscrT3zbLP5RLp+E0JWUPrGzJnSTMHxYHBZHmUvxzNvjhOoNwTJy0DKey3LZe9WG9n
	RkB2mz0uq7ZQFEGVphPFk92aODHXgekwI2awX6FPhdqtB/Wg0owkXJfrgz5WZPJGkM2SvITvssK
	y3pYxJ+dph6fVzpHuO8qaTi88eZ6IeQgL5FIZH9GAhJxu9h/X7kEzl08zVSrQFgv7P5guWl3CPi
	0XQEf6mgrH91PNw==
X-Received: by 2002:a05:6871:530c:b0:518:c8e:dd3d with SMTP id 586e51a60fabf-51a781deb1bmr16919256fac.22.1798474591993;
        Mon, 28 Dec 2026 08:16:31 -0800 (PST)
Received: from linux (static-198-54-128-124.cust.tzulo.com. [198.54.128.124])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-5294c4dc7e2sm6040372fac.4.2026.12.28.08.16.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 08:16:31 -0800 (PST)
Sender: George Gaidarov <gdgaidarov@gmail.com>
From: George Gaidarov <gdgaidarov+lkml@gmail.com>
To: linux-btrfs@vger.kernel.org
Cc: dsterba@suse.com,
	mason@kernel.org,
	wqu@suse.com,
	johannes.thumshirn@wdc.com,
	fdmanana@suse.com,
	gality369@gmail.com,
	stable@vger.kernel.org,
	George Gaidarov <gdgaidarov+lkml@gmail.com>
Subject: [PATCH v2 1/2] btrfs: reloc: unlink orphan reloc roots before dropping them
Date: Mon, 28 Dec 2026 16:15:02 +0000
Message-ID: <20261228161503.3697222-1-gdgaidarov+lkml@gmail.com>
X-Mailer: git-send-email 2.56.1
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

From: ZhengYuan Huang <gality369@gmail.com>

When a mount finishes an interrupted relocation, clean_dirty_subvols()
drops the orphan reloc roots without removing them from
rc->dirty_subvol_roots. btrfs_drop_snapshot() frees the root, and the
list_del_init() of the next entry then writes to the freed memory. On btrfs
for-next of 2026-12-28:

  BUG: KASAN: slab-use-after-free in clean_dirty_subvols+0x395/0x410
  Write of size 8 at addr ffff88810acd0810 by task mount/223
   clean_dirty_subvols+0x395/0x410
   btrfs_recover_relocation+0xf6c/0x13e0
   btrfs_start_pre_rw_mount+0x828/0xe00
   open_ctree+0x4899/0x4d1c
  Freed by task 223:
   kfree+0x1dd/0x5b0
   btrfs_drop_snapshot+0x18cd/0x20e0
   clean_dirty_subvols+0x269/0x410
   btrfs_recover_relocation+0xf6c/0x13e0

A power failure during a metadata balance is enough to trigger this, if a
transaction was committed when only some of the reloc trees were merged.

Remove orphan reloc roots from the list before dropping them, as is
already done for subvolume roots.

Fixes: 30d40577e322 ("btrfs: reloc: Also queue orphan reloc tree for cleanup to avoid BUG_ON()")
Link: https://lore.kernel.org/linux-btrfs/20260310075447.2088205-1-gality369@gmail.com/
CC: stable@vger.kernel.org # 5.10+
Signed-off-by: ZhengYuan Huang <gality369@gmail.com>
[ Reword the commit message, add a new KASAN report. ]
Signed-off-by: George Gaidarov <gdgaidarov+lkml@gmail.com>
---
v2:
- Reworded the commit message and added the call traces, as asked by Qu.
  ZhengYuan agreed that I send it and keep him as the author.
- No change of the code.
- Tested on RAID1, on copies of the disks taken during balances: 19 of 19
  copies with an orphan before a merged root gave KASAN or SLUB reports
  before, 0 of 13 after.
- Tested on for-next of 2026-12-28: 5 of 5 mounts of such a copy gave KASAN
  reports before, 0 of 5 after.
- v1: https://lore.kernel.org/linux-btrfs/20260310075447.2088205-1-gality369@gmail.com/

 fs/btrfs/relocation.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/fs/btrfs/relocation.c b/fs/btrfs/relocation.c
index 4f8deaeab321b..3f5dc3bac0a24 100644
--- a/fs/btrfs/relocation.c
+++ b/fs/btrfs/relocation.c
@@ -1595,7 +1595,8 @@ static int clean_dirty_subvols(struct reloc_control *rc)
 			}
 			btrfs_put_root(root);
 		} else {
-			/* Orphan reloc tree, just clean it up */
+			/* Orphan reloc tree, unlink it first and clean it up */
+			list_del_init(&root->reloc_dirty_list);
 			ret2 = btrfs_drop_snapshot(root, false, true);
 			if (ret2 < 0) {
 				btrfs_put_root(root);
-- 
2.56.1

