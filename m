Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798119205;
	b=vcwI3np3oKRpgqjRLmgNIR0sXooMN36OH+zOAv3TqXTYIIiaxEG9vDAdkjhaLue7HL07
	 RiP95Io7K/swUlrjJQrK6Q7UkWQp6a4QFPDJRdrNYV2dog6yGIdPpVSG2m2nFGUeLQsil
	 sFACPXYjY677AEKSN2x2bGe9WBPBDbmK3ys+hZsWPsoO2du+kF46urMAhu3jTUd4oMfGK
	 vL4oejAyWWjc6F48GngcubtcNBlFEvO83D44fcBLR0tHhMZ+e9cJ6xkn7NxBaHvMHD/Jb
	 qGhyqylmJMDXToxEA5qpd1LNsxYGp9u/TB5mMcx2gS7gyg2/6Sre7eir7GJ+xEpc1rA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798119205;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Sender:From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=xfvP+mCgOr3ABDye4DP0V7PRTCtLVT80o3e9Mkt6tjQ=;
	b=vWHCBIiiAMBbY4jTg9oTYIhkacDgRBAAJ0vohYXIlZR2qLSaJ4kFNo+NXWsuaSRN9sDK
	 +x7GQ7W9CNlMXp+H7WTPaMzTAmS1hBbmjhQAl0Zpmb7l4TQXtna0NegwK62EdFPhTeGAY
	 y53y8QSIUHTIjCGYfWBTGvQAYd3a2xuuSN/o16Wq+ZlseUAbTRDTs6TV9qPy12ngjYsIm
	 LhyxB+U1jZpZeE7SVbZGR9n95wYda+yt4bCI1RpzIDiFqrxRN2yJTkleVzBNXCsfwV9Jp
	 /FreYjuyLCtqjAdZPWpyqTMClBcN4xYy0m0I9QfKHJYfs9GsM9i8pFrrMpen8s4a5Bw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zN0E0vII;
	arc=none smtp.remote-ip=209.85.218.44
Received: from mail-ej1-f44.google.com (mail-ej1-f44.google.com [209.85.218.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE537606A31A
	for <linux-btrfs@vger.kernel.org>; Thu, 24 Dec 2026 13:33:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AE537606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zN0E0vII
Received: by mail-ej1-f44.google.com with SMTP id a640c23a62f3a-c566b9e2899so456700066b.0
        for <linux-btrfs@vger.kernel.org>; Thu, 24 Dec 2026 05:33:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798119203; x=1798724003; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:sender:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xfvP+mCgOr3ABDye4DP0V7PRTCtLVT80o3e9Mkt6tjQ=;
        b=zN0E0vIIpwv4XawB60EyNRPOSHvbJgk9PRiH033bII/6yScVurpsp6ha1G2x1BeEqx
         nZTxjjivbQVwQfnjoH74q/39lSMjo8i5CrcinSGC2jh03NBOeDA/05F+7KD+AxjRF2rc
         oAnAqra8MZ0MupseXCy8AtZufLzI8IpfhN8s2W2VAmVwaTCwzvQKDXVtRza6gbegqgdq
         WZqivkN03dg9FaloxSH3EKEz1iCvhnW9fOCvPV8fdnbL7JZA1OVgC4TU7cCqdcqk05jP
         +K4EbmFVgt1fwkmGzfyEG1aObNgmY3wkYIaJDSvqQuoO225UgRaYFl3kXqS/E33VzjIh
         cINA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798119203; x=1798724003;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:sender:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=xfvP+mCgOr3ABDye4DP0V7PRTCtLVT80o3e9Mkt6tjQ=;
        b=y+7niRBpVJ/tU6fb44Ol338HTCrjEJZJVe+sA5Ru+OzqA9LXzS/KqneFSnFmDa4DtW
         qMF9unUduY0kstMR41fMRASiGD3s+XqZT/vX3blCuMHwuwdrfsBuD3IBXAEd8Bo1/QlI
         0fXhftO+M4JjaliMzf7hxeKjV4ZjKgDWdVCWfPHdoutLmKjFfL3wShcPnFIhWj1XHDh2
         4/tOT0c9tCUwGXym7/MxwKI9z6Ix2hUJj9r/q7WNIyK4zIM5rPhvgyWCbxqWFIk4nVG8
         OkzTlcPsfPnfgo63AcvlaTM7QSQWtafS3JZcHChwNy74s900dn55JqX8h6nstsY9n2Hm
         5Q7g==
X-Forwarded-Encrypted: i=1; AL+hErErckk3TjSKRcMeE8onNoeTLHbzRx9Wjyv7GwB9/Atv2NBKKvq7yP70DIRnSMef2z2T+aP9E66GMPXLwA==@vger.kernel.org
X-Gm-Message-State: AB4q+uHVJFMzx/O7GWRL0Jw9HAGSnOsWQPxiPytA8AlZCiJEwFV+xRn1
	Xv1tMiSlVP92K1bl3C8LLdyotk8kHFahpSYOiYP00bH/XgQGTDH37qrk
X-Gm-Gg: AZFdTZd0Y86Tvp6kkhShe9CggC1LiWrmYlaECwMdDITvwaFM6wnvkxCqGExEctzjx0x
	yPJyzqMdg8ZTwkKwtElC+c5aKYFy3IFmceZCi/Bw9sFH1d6CEDLL05/ncfL8v+oL4iJ8oNOVlbg
	ssDvYVyYOYjmIkzEFilkPYOwoOk1Z0j0Imn/J/4mxK0QegVDvkonfQzeV/a8MHeT4zNGBsuWQ7f
	ejsYYQsi2JA6rxrp6L3wF1EhI4Dmoa1wla25sn9tKEfkgI0QeatzoqI2sZHxSKwmoCw/cbctAi1
	1T23ImtkW/QPm71miEcDeYn5XTtJUeXlkfX8jH4DwwxPsC8k1GLIIfkh7s+MTaCC6EB7MPLIMOs
	TRBAwvpHL7fOTn9lzv1eQVi7IbJ3yxBaQV34pnZn61hLtUA+1gjlvF+grghdyJg4+bLpIT7igzm
	trdnflVQCgHMpX0Y3m0KcuB4CHnLsyYe8R/yEhTdGOX8ZMvLp0Ncd/Bn8vA6h4g0D1+alP6lfPP
	jJXGfA7xGoJj0G88DQs9OOs3tLgNgXq01AsWGa5+92UcOmsHKTN2Bhl29lRQ6po7NTVchOIpUrB
	5l4Bn6KCxicsx+yYWw4WIaUSFUEN/eXhdYQK9XCL2fuDlh1RvsdwuqCeUyMoWolqq3Ug4ZkIZx2
	DYYxB
X-Received: by 2002:a17:907:d40e:b0:c46:7645:861 with SMTP id a640c23a62f3a-c59ea5ff553mr606580466b.7.1798119203015;
        Thu, 24 Dec 2026 05:33:23 -0800 (PST)
Received: from [127.0.1.1] ([2a01:799:3a1:9700:2307:de8e:a814:88ab])
        by smtp.googlemail.com with ESMTPSA id a640c23a62f3a-c599a5f292csm442500566b.31.2026.12.24.05.33.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 05:33:21 -0800 (PST)
Sender: Torstein Eide <torsteine@gmail.com>
From: Torstein Eide <torsteine+linux@gmail.com>
Subject: [PATCH v3 0/5] btrfs: keep raid56 P/Q correct on the dev-replace
 target
Date: Thu, 24 Dec 2026 14:33:17 +0100
Message-Id: <20261224-btrfs-raid56-replace-parity-v3-0-0eb557702f85@gmail.com>
X-Mailing-List: linux-btrfs@vger.kernel.org
List-Id: <linux-btrfs.vger.kernel.org>
List-Post: <mailto:linux-btrfs@vger.kernel.org>
List-Help: <mailto:linux-btrfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-btrfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-btrfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-btrfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/43OvW7DMAwE4FcJNJetJP8gztT3KDqQMhWzSGyDU
 o0Egd+9lrtkKjre4fDhHiaxCidzOjyM8iJJpnEL1cvBhAHHM4P0Wzbe+tZ574CyxgSK0jctKM8
 XDAwzquQ72JrpSHjEpolmE2blKLdd//j8zembvjjkQpYFYWIgxTEMpdrxtzgpjHzLZTBIypPe9
 3+LK9D/riwOHHRNWxE5itba9/MV5fIapqspVxb/bFV/Wx4s9F1Xx9o6jrF7ttZ1/QF8xMK5RQE
 AAA==
X-Change-ID: 20261221-btrfs-raid56-replace-parity-04eb8ba8a55f
To: David Sterba <dsterba@suse.com>, Chris Mason <mason@kernel.org>
Cc: Qu Wenruo <wqu@suse.com>, Christoph Berliner <caberliner@gmail.com>, 
 linux-btrfs@vger.kernel.org, Torstein Eide <torsteine+linux@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openssh-sha256; t=1798119200; l=6103;
 i=torsteine+linux@gmail.com; s=default; h=from:subject:message-id;
 bh=4udGFYaRB72jdIyT7Y4M9QXs0EBbDz3k2qIrR7r/ArM=;
 b=U1NIU0lHAAAAAQAAADMAAAALc3NoLWVkMjU1MTkAAAAgsfpyQ6/6xYu5ckCOVCuyVpNp+JWsW
 +06rv7xdGhnfB0AAAAGcGF0YXR0AAAAAAAAAAZzaGE1MTIAAABTAAAAC3NzaC1lZDI1NTE5AAAA
 QINc5NVAQAjn/VAKSqXq6V6VUXWnIOu5I44ebzxaJzviUcwAbgC1Nhg03zKOcwFeONi9MpLKy2i
 7rNv8oUORHAo=
X-Developer-Key: i=torsteine+linux@gmail.com; a=openssh;
 fpr=SHA256:DggMlMJPRKf/Qor1XZYXI/W6wDjoRHLgBF+kDBvUizg

Problem
=======

After a RAID5/6 dev-replace, P/Q can be wrong for the new device. If
another device fails later, files are lost. This happens in two cases:

- Free sectors are not copied, but P/Q cover them (patch 5). Christoph
  reported this.
- A write during the replace sends only its new sectors to the target
  (patch 1). v1 did not fix this.

Patch order
===========

Patches 3 and 4 must come before patch 5. Without the extra commit in
patch 3, the copy of free sectors could overwrite new data. The cost is one
more transaction commit for each RAID56 block group. Patch 4 fixes a wrong
full stripe length. With that length, patch 5 would skip free sectors after
a balance converts to RAID56.

The races in patches 2 and 3 come from reading the code. They were
not seen in a test.

Known limit with "replace -r"
=============================

"replace -r" can give the target other content than the source, because it
rebuilds from P/Q. Without a csum, a sub-stripe write cannot tell which one
is good. Patch 1 sends the source content, as the new P/Q is calculated
from it. If the source has silent corruption, this overwrites a good copy
on the target. Christoph saw the same without "-r", after a write error of
the source. With "replace -r", for-next keeps the good copy if no device
is missing, so this series makes that case worse.

To keep the target content is not safe either. If the source has old bytes
in preallocated sectors, P/Q does not match the target. New writes to the
same full stripe are then lost if another device fails.

Possible next step
==================

A better fix may be to write no new blocks to the source during
"replace -r": make its RAID56 block groups read-only until the replace
ends, and allocate new chunks on the other devices. P/Q then stay
unchanged, also if the replace is canceled. The cost is free space: on an
almost full filesystem, writes then fail with ENOSPC, unless some block
groups are made writable again. That can be a later series. Is this the
right direction?

Testing
=======

Tested in a VM, raid5 on 3 devices and raid6 on 4. The test:

1. Write files, and delete three of every four.
2. Replace devid 1 with a device full of random bytes. At the same time,
   preallocate 1 MiB files and write every second 64 KiB of them.
3. Compare P/Q with the data on the disks.
4. In a separate run, read all files with other devices missing.

Full stripes with wrong P/Q:

              before         after
  raid5       339 of 3771    0 of 5091
  raid6       252 of 3205    0 of 4704

Files with wrong content when other devices are missing after the replace:

              before         after
  raid5       1 of 321       0
  raid6       30 of 247      0

"Before" is for-next at 67ba1c63e68b. The load is random, so the totals
differ. The P/Q test ran five times with this series, always with 0 wrong
stripes. The other numbers are from one run.

A balance from single to RAID5 before the replace gave 4 of 216 wrong
stripes with v2, and 0 of 218 with this version.

If a free sector cannot be read or rebuilt, the replace warns and continues.
P/Q can then be wrong for that sector.

Christoph sent two fstests for this series. Both fail on for-next and pass
with this series, three runs each:
https://lore.kernel.org/fstests/20261224115438.876450-1-caberliner@gmail.com/

I sent five more, for RAID6, "replace -r" and a source with read errors:
https://lore.kernel.org/fstests/20261224-btrfs-raid56-replace-tests-v1-0-297c2ded347d@gmail.com/

373-376 fail on for-next and pass with this series, three runs each. 377
passes on for-next and fails with this series. It is the known limit with
"replace -r" from above.

Replace tests with a missing source, bad sectors, power cuts, cancel and a
failing source pass. The fstests replace and scrub groups pass, except
btrfs/282, which also fails without this series in this VM.

One test still fails, with and without this series: if the target fails
during the replace, a later scrub corrects one error.

Credits
=======

Patches 1-3 are from Christoph, split from one patch. Patch 5 is the v1
patch with fixes.

---
Changes in v3:
- Add patch 4: fix the full stripe length after a convert (Sashiko).
- Patch 2: reschedule while the rbio cache is dropped (Sashiko).
- Patch 5: stop at the end of an unaligned chunk (Sashiko). The v2 fix
  for this was not complete.
- Patch 5: warn about free sectors which cannot be read (Sashiko).
- Describe the limit with "replace -r" (Christoph).
- Link to v2: https://patch.msgid.link/20261223-btrfs-raid56-replace-parity-v2-0-d994f401eff9@gmail.com

Changes in v2:
- Add patches 1-3 from Christoph: writes during a replace.
- Commit before the copy, so new data is not overwritten (Sashiko).
- Clear the error of a free sector after a good rebuild (Sashiko).
- Do not write past the end of an unaligned chunk (Sashiko).
- Reuse queue_scrub_stripe(), which also keeps cond_resched().
- Rebase on btrfs for-next, 67ba1c63e68b.
- Link to v1: https://patch.msgid.link/20261221-btrfs-raid56-replace-parity-v1-1-9563bb1bf000@gmail.com

---
Christoph Berliner (3):
      btrfs: raid56: write all data sectors to the dev-replace target
      btrfs: dev-replace: drain bios and drop the rbio cache at the switch
      btrfs: scrub: commit before dev-replace copies a raid56 block group

Torstein Eide (2):
      btrfs: fix full stripe length of the first new raid56 block group
      btrfs: scrub: copy free sectors of raid56 data stripes on dev-replace

 fs/btrfs/dev-replace.c | 17 +++++++--
 fs/btrfs/raid56.c      | 15 ++++----
 fs/btrfs/raid56.h      |  1 +
 fs/btrfs/scrub.c       | 98 ++++++++++++++++++++++++++++++++++++++++++++------
 fs/btrfs/volumes.c     |  3 --
 5 files changed, 110 insertions(+), 24 deletions(-)
---
base-commit: 67ba1c63e68b43b5644fa5cd1050c645952dbc9f
change-id: 20261221-btrfs-raid56-replace-parity-04eb8ba8a55f

Best regards,
--  
Torstein Eide <torsteine+linux@gmail.com>

