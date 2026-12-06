Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796573586;
	b=B6nut7SEWiN4Ub+mwns2e0584LWjEgNUA7ElpoIg9S1x/V9OibLLptwesZdhom9v+6i4
	 pWQ7173a36bzq86wLbCQRrWObvyYm4xJItrM8eBAewyJ/lbTaSw7lBwjDxcq+TdRp4uir
	 dOQl+LBVIdpNvgMhsUNJU1+ttLLa7ORySP/EFVVLad0YukzInxfE8y/0bK6X8POJJkgGU
	 lG7VlRIgUQIpxj8J2vI36l7hBjbD89+FGLnOne78Bbt/OUkSbZ0Ea6Ms8SZYmmOMIt1d6
	 NPpDIhrknke4tNvx+GYVgvlrNza37g0+QguK96MMrw/jki3ZPT3v53Bgbxv878+rfPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796573586;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=BBvdEtN7hb1D8nt33Tj6FCjCe7LkjismgR5AnOXmONM=;
	b=hjARJaeJ9aJj7ETuB/AJuoGSjmXNodIBAWw3yBCGHxB+mhOAz1yx6/zKgGuK+VY0PP82
	 Q2RDxUlA9EMygNxI27K4I45yuMDUy27x8esW5TNBJmE5eMcaOENKJez6s91W9hqlCvxBp
	 WVlEB/YnGJNCmYWa9CSI9JMWkLFkzpQRfIE6T5ruzUKHsGHXXXAitLIhLVreMqeb43TCK
	 nw4mKsybMVjBPKoBa7xmFvgNATWXUMnxCHiY5o2Ux8worLmfBMOTOgO29j8+HtavG4Hqw
	 qyvenup7sZQ16yCpIreywcd000V+qNXPJmKfPpFz4Sz7i5kPT4tbPTAAufApEvsue3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AEv65PCL;
	arc=none smtp.remote-ip=74.125.227.130
Received: from mail-pj2-f2.google.com (mail-pj2-f2.google.com [74.125.227.130])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38003606A31F
	for <linux-btrfs@vger.kernel.org>; Sun,  6 Dec 2026 16:13:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 38003606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AEv65PCL
Received: by mail-pj2-f2.google.com with SMTP id d9443c01a7336-2efb7c0225bso5453225ad.1
        for <linux-btrfs@vger.kernel.org>; Sun, 06 Dec 2026 08:13:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796573585; x=1797178385; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=BBvdEtN7hb1D8nt33Tj6FCjCe7LkjismgR5AnOXmONM=;
        b=AEv65PCLhpgXyptV0VRpIXrMK9Iw+v7d27XGYensQppQL0oOSQGny9IPKkSYOO4gg2
         x3y11yRkP2DzeXjOfof3e4Idzt4+nukKOUh/QET8aHfuHyWE8K7FGfKVlGGO164o2w2L
         GyrTrSegRFJ3T+xYDIvLmjLMytjJsvmqhjKca6IpqeeZ4zDaqtpuM2Qeiu5BDZUOuUqr
         NBcEEu2WyGaspKjdoAg5yOebuhnXS/b/jmxIGlPPx2U4fds2Ir5E/PnpzfJxoPZmiN6/
         FsM5I4i5/5wQNy6YvXvH38iXOCC9B1hy4GkWdWGU3dflFyFbhwjtzGXPrkiiW1RQ+kzM
         aVuw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796573585; x=1797178385;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BBvdEtN7hb1D8nt33Tj6FCjCe7LkjismgR5AnOXmONM=;
        b=KjBuNuBz9qzFdufcEeGxfD2vvrtdzIKmmBf+blKjCiDndmP8fyR6g89vCeqwPxVbT8
         856rt1hVmtMfc0pDiaPGibHa/Ov2JrOf45YAmjBhlhezvmmuuPmMklwSJkvLZtFrKHF9
         /EQHm7Acp0zAPMKaG61nlNwnxNbThZnJf/30FP3Y6NQNvgvocu0HVbnAcmXXBCwzOOe6
         ZZsevpm232KDSyRI6EcjG3/5c7bQ1i3GnqT7ORUKrc28MdoqrzrNvJcQcwB/H61YhJFj
         RS9LmjJ+Cc9cQX42XU3ZCALR4R8CTzrDwVKY/xmvDOCuRJQD/n5d4ySS7YRtHaC4fkG5
         TnSA==
X-Gm-Message-State: AB4q+uFXkLVI2y/Vd8N81f4BXd/mXJrznnbLdSpjIyDIKK6st5VN9mFN
	EDU/DN/pmSBqYneW+MrU2T+B1EJp4z7V2v12QdfQVIy1j/nu5PXiCOUPm2icr6Qni7EmvHyd
X-Gm-Gg: AZFdTZdgcJqX76uLXP0o2eoWdzScVK/0letwOlTqGZNs7Zg/LpcCZ8x/eE/IyiOcwAS
	68E7ldZbUq1M1Qw+oZ7P/sX/4BxpVmbFq+myBb0VIqBVvRlZeSjLxkfaw5jKeZZgkMZIeyTZd44
	vuZoKHG/uz4fgMOgXLDuF27nJPcEGRaLgykq+NxggIwq2w2I2sbKPHR52b4b4ra8Jlmvfi6F/5E
	SldgkypY3Hj88bcFF3vps9vJH0XUvn5wfiyYZvAJSnCp7Cg23NgoOvqv9zi1iOIcuQtIlU40Y/Y
	rSfFLwyxIL6dm/o36SMRtTLPHnyt9RbSII9viOHj8PE0bbhNh213fda2l6QFmSZDIsMvlc3IIg4
	jpguOxLKs/ctDh9MetywUAiSfm805reccbeXZqJAeajz0tmzUOC1ghCU2UZywqRPZhQYEsbHZ7g
	2l4Lcjga1PF42p2jxItSQtqhX8Qzhg8IH1mBAJFcyp70Yw7Zt0Oaku5WBcelmbMPjS0Mtdc/Ed/
	pAGFwOplY0CkUwNUFocMdNT9jxFkCw6jq0nvcCFY4zx2baERRyD3dZzTFQ3v9OpxbKnC/XaPLVp
	+AlS2OX5b3BqZxjWrN+9O/v0vk4=
X-Received: by 2002:a17:902:ea10:b0:2ed:662:e485 with SMTP id d9443c01a7336-2f1ba05958dmr56340615ad.2.1796573585359;
        Sun, 06 Dec 2026 08:13:05 -0800 (PST)
Received: from localhost.localdomain ([240e:b8f:a53:3a01::4e8])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b796469dsm37395915ad.66.2026.12.06.08.13.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 08:13:04 -0800 (PST)
From: W A <waautomata@gmail.com>
To: linux-btrfs@vger.kernel.org
Cc: dsterba@suse.com,
	naohiro.aota@wdc.com,
	johannes.thumshirn@wdc.com,
	mason@kernel.org,
	linux-kernel@vger.kernel.org
Subject: [BUG] btrfs: zoned: btrfs_commit_transaction() aborts with -EAGAIN (-11) when active zones are exhausted
Date: Mon,  7 Dec 2026 00:10:14 +0800
Message-ID: <20261206161017.50644-1-waautomata@gmail.com>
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

Hi Btrfs maintainers,

Disclosure (Documentation/process/generated-content.rst &
Documentation/process/coding-assistants.rst):
  I am reporting a real-world zoned Btrfs bug encountered on my
  production NAS. The code-level root-cause analysis, minimal QEMU
  reproducer script, and experimental prototype fix patches referenced
  below were primarily written with an AI coding assistant (Antigravity
  / Gemini). I personally verified the production failure, the mainline
  reproducer, and the post-fix test results (QEMU/fstests and physical
  drive recovery), but I am not a Btrfs kernel developer and do not
  have the expertise to evaluate or defend the internal design of the
  prototype patches in code review.

  Per Documentation/process/generated-content.rst ("If you are unable
  to do so, then do not submit the resulting changes"), I am submitting
  this as a bug report rather than a formal PATCH series (no
  Signed-off-by tag is added). Because coding-assistants.rst asks AI
  workflows to also produce and test a fix, I will post the 3 unsigned
  prototype patches as replies to this thread (tagged [REF 1/3]..[REF
  3/3] so they are not treated as formal patches) purely as a reference
  in case they save time during investigation.

1. Summary & Affected Versions
------------------------------
On zoned Btrfs filesystems with a finite active/open zone limit (such
as Host-Managed SMR HDDs like HGST Ultrastar DC HC620 with
max_open_zones=128 and max_active_zones=0, enforced since v6.17 commit
04147d8394e8 "btrfs: zoned: limit active zones to max_open_zones"),
metadata writeback during btrfs_commit_transaction() can abort with
-EAGAIN (errno=-11) and force the filesystem read-only:

  BTRFS error (device ...): error while writing out transaction: -EAGAIN
  BTRFS error (device ... state A): Transaction N aborted (-EAGAIN)
  BTRFS: error (device ... state A) in btrfs_commit_transaction:2609: errno=-11 unknown
  BTRFS info (device ... state EA): forced readonly

Observed on:
- Production: Arch Linux x86_64 running 6.18.66-1-lts and
  7.3.6-arch1-2, btrfs-progs v7.3, on HGST HSH721414ALE6M4 (14TB HC620
  HM-SMR, FW L4GMW240, 52156 x 256 MiB zones, 524 conventional zones,
  max_open_zones=128, max_active_zones=0; Data=single, Metadata=DUP,
  System=DUP; mount opts: noatime,nodiratime,compress-force=zstd:3,
  space_cache=v2; SMART PASSED, `btrfs device stats` all 0).
  After ~1.06 TiB of `btrfs receive --compressed-data`, the drive ended
  up at 126/128 open zones (2 superblock log zones + 124 nearly-full
  DATA zones with 4-508 KiB left). Subsequent mounts and `btrfs balance
  start -musage=85` repeatedly aborted with -EAGAIN -> forced readonly.
- Mainline verified: Linux v7.4-rc6, commit
  9d6d8bdd5ad5f97fc1894cdf89a6aeb3184d49d3 (already includes commits
  2620bd97e034, d459ee05a113, 8c3d1c20617e, 5e79f39fbeea, and
  bcad7df05237).

2. Minimal Standalone Reproducer (Mainline v7.4-rc6)
----------------------------------------------------
Deterministically reproduces on unpatched, untainted vanilla Linux
v7.4-rc6 (9d6d8bdd5ad5) in ~30 seconds using a memory-backed zoned
null_blk device (512 MiB, 4 MiB zones, 4 conventional zones,
max_open=14, max_active=0):

---8<--- repro_zoned_eagain.sh ---8<---
#!/bin/bash
# SPDX-License-Identifier: GPL-2.0
set -euo pipefail

NAME="nullb_repro"
MNT="/mnt/btrfs_zoned_repro"
CFG="/sys/kernel/config/nullb/$NAME"
DEV="/dev/$NAME"

cleanup() {
    umount "$MNT" 2>/dev/null || true
    rmdir "$MNT" 2>/dev/null || true
    if [ -d "$CFG" ]; then
        echo 0 > "$CFG/power" 2>/dev/null || true
        rmdir "$CFG" 2>/dev/null || true
    fi
}
trap cleanup EXIT

mountpoint -q /sys/kernel/config || mount -t configfs configfs /sys/kernel/config
modprobe null_blk nr_devices=0 2>/dev/null || true

mkdir -p "$CFG"
echo 512  > "$CFG/size"
echo 4096 > "$CFG/blocksize"
echo 1    > "$CFG/memory_backed"
echo 1    > "$CFG/zoned"
echo 4    > "$CFG/zone_size"
echo 4    > "$CFG/zone_nr_conv"
echo 14   > "$CFG/zone_max_open"
echo 0    > "$CFG/zone_max_active"
echo 1    > "$CFG/power"

mkfs.btrfs -q -f -d single -m dup "$DEV"
mkdir -p "$MNT"
mount "$DEV" "$MNT"

# Fill 12 DATA zones to (zone_size - 4 KiB) so they remain active.
for i in $(seq 1 12); do
    dd if=/dev/urandom of="$MNT/d_$i" bs=4096 count=1023 status=none
    sync
done

# Create metadata + fsync (tree-log) and remount in a loop.
# Unpatched v7.4-rc6 aborts around round 6 with -EAGAIN.
for round in $(seq 1 12); do
    mkdir -p "$MNT/r_$round"
    for i in $(seq 1 2000); do
        echo "data_${round}_${i}" > "$MNT/r_${round}/f_$i"
    done
    dd if=/dev/urandom of="$MNT/log_$round" bs=4096 count=1 conv=fsync status=none
    sync
    if grep -q " $MNT btrfs ro," /proc/mounts; then
        echo "REPRODUCED: filesystem forced read-only at round $round!"
        dmesg | tail -n 20
        exit 1
    fi
    umount "$MNT"
    mount "$DEV" "$MNT"
done
---8<--- end repro_zoned_eagain.sh ---8<---

Trimmed dmesg on unpatched v7.4-rc6 (9d6d8bdd5ad5, captured with
device nullb0), round 6:

  BTRFS error (device nullb0): error while writing out transaction: -EAGAIN
  WARNING: fs/btrfs/transaction.c:2609 at btrfs_commit_transaction.cold+0x46/0x414
  Call Trace:
   btrfs_sync_file+0x54d/0x670
  BTRFS error (device nullb0 state A): Transaction 53 aborted (-EAGAIN)
  BTRFS: error (device nullb0 state A) in btrfs_commit_transaction:2609: errno=-11 unknown
  BTRFS info (device nullb0 state EA): forced readonly

Mounting with pre-exhausted active zones (14/14, active_zones_left == 0)
followed by metadata writes, fsync, and `btrfs balance start -musage=85`
also immediately aborts with -EAGAIN on unpatched v7.4-rc6.

3. Suspected Root Cause (fs/btrfs/zoned.c)
------------------------------------------
1. Partial multi-stripe activation leak in btrfs_zone_activate():
   Stripes are activated one by one without rollback. Activating a DUP
   metadata/system/tree-log block group (2 zones on one device) with
   active_zones_left == 1 activates stripe 0 and decrements
   reserved_active_zones before failing on stripe 1, leaking 1 active
   zone and 1 reservation without setting
   BLOCK_GROUP_FLAG_ZONE_IS_ACTIVE.

2. Active metadata/system block groups not tracked on mount:
   btrfs_check_active_zone_reservation() deducts active sequential
   stripes from reserved_active_zones on mount, but leaves
   fs_info->active_meta_bg and fs_info->active_system_bg NULL. After
   remount, switching to a new sequential metadata/system block group
   sees *active_bg == NULL and leaves prior ones open, driving
   reserved_active_zones negative until active_zones_left hits 0.

3. Missing deadlock-free fallback in check_bg_is_active():
   - Normal metadata/system activation never finishes idle active DATA
     (or idle extra sequential METADATA/SYSTEM) block groups when
     btrfs_zone_activate() fails, returning false -> -EAGAIN ->
     transaction abort -> forced read-only.
   - Tree-log activation only calls btrfs_zone_finish_one_bg() once
     (freeing 1 zone, insufficient for DUP when active_zones_left == 0).
   - btrfs_zone_finish_one_bg() does not skip conventional data block
     groups or block groups already clearing
     BLOCK_GROUP_FLAG_ZONE_IS_ACTIVE.
   - Calling btrfs_inc_block_group_ro() from btrfs_commit_transaction()
     -> btrfs_write_and_wait_transaction() would self-deadlock on
     BTRFS_TRANS_DIRTY_BG_RUN / ro_block_group_mutex, so finishing a
     zone during metadata writeback needs a non-transactional path.

4. Prototype Fix Verification (Reference Only)
----------------------------------------------
An AI-drafted 3-patch prototype against v7.4-rc6 (9d6d8bdd5ad5)
addressing the 3 items above (build-clean, checkpatch.pl --strict
--no-signoff clean) was tested as follows:

- QEMU (x86_64, v7.4-rc6, CONFIG_BTRFS_ASSERT=y,
  CONFIG_PROVE_LOCKING=y):
  - Reproducer above: passed all 12 rounds, `btrfs check --readonly`
    clean, zero lockdep/dmesg warnings.
  - Pre-exhausted 14/14 mount + metadata/fsync + `balance -musage=85`:
    passed (finishes idle DATA zones 14 -> 9, relocates 7/20 chunks,
    stays rw).
  - Concurrent `compress-force=zstd:3` + fsync + `balance -musage=85`:
    passed cleanly.
  - fstests (QEMU+KVM, CONFIG_BTRFS_DEBUG=y, CONFIG_BTRFS_ASSERT=y,
    CONFIG_PROVE_LOCKING=y, 6x zoned null_blk, zone_size=64 MiB,
    zone_nr_conv=0, max_active=14, max_open=14):
    - `-g zone`: 4/5 pass (`btrfs/237`, `btrfs/273` with `-O
      ^block-group-tree`, `generic/781`, `generic/793`), zero lockdep
      warnings (`btrfs/335` fails due to pre-existing upstream
      `btrfs_load_zone_info()` behavior on `new == true`).
    - `-g btrfs/auto` (360 tests): 224 pass, 104 notrun, 32 failures
      unrelated to this issue; zero `-EAGAIN` aborts and zero warnings
      in modified paths (lockdep hit MAX_LOCKDEP_CHAIN_HLOCKS during
      `btrfs/004`/`btrfs/212`).

- Physical hardware (affected 14TB HGST HC620 HM-SMR, v7.4-rc6 +
  prototype patches):
  - Mounted rw from the failing 126/128 active-zone state, resumed the
    aborted `balance -musage=85 -susage=85`, finished idle DATA zones
    (124 -> 122), and relocated all 17 metadata|dup + 1 system|dup
    chunks cleanly (`status: 0`, ~27 min; unpatched 7.3.6 aborted on
    chunk 3 with -EAGAIN).
  - Sustained +1.45 TiB compressed writes (Data 1.06 -> 2.51 TiB) over
    ~8h uptime; active zones dropped 126/128 -> 7/128, filesystem
    stayed rw, zero dmesg Btrfs errors/warnings, `btrfs device stats`
    all 0.

Not tested: multi-device zoned RAID profiles (RAID0/1/10 with
raid-stripe-tree), NVMe ZNS hardware, and full fstests `generic` group.

Unsigned reference prototypes (against v7.4-rc6 9d6d8bdd5ad5), posted
as replies to this thread:
- [REF 1/3] btrfs: zoned: avoid partial zone activation leak on failure
- [REF 2/3] btrfs: zoned: track active metadata and system block groups on mount
- [REF 3/3] btrfs: zoned: finish active block groups when metadata activation fails

I am happy to run additional tests or gather further diagnostics on
request.

Best regards,
W A
