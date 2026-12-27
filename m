Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798390138;
	b=jsE5cLIT/sskhTt1O10UCLg8Xo6SUQhbbb4Pd+7gFN+VzjDqOX5DZCduY/gAL4inYpRS
	 WnkELNMIgsMYnMY2RmTvHwtWsEc6Non6hXdIeDUXrT4N6k+2/WyiRNgS1tJsf/HUJ4PBC
	 7eIGkv1SbmM0t+Eqi4Dx7oHvCPKOyWkVJcS7NuUwq2YDNQci1R0H9qj9e9XYtKXI/Hg4d
	 k3VHlHFvCqNwqaNX2+mPra16H+NlYe/BpXWVAML3srpdmQk7FwHmNImwUlhTZvvQGjAbb
	 qIHbwewoQdYxcIrbZ3h7L1lh/Y5N3Au1yDq68w2P6qqXtFbQw3kQtTs6+5HzOILW51A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798390138;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Sender:From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=4Zc4QBJh6yw01r6S5y3RaxhB95JgZUSI21YtzyAXMy4=;
	b=Xl3kVxFn8Uf7v4lu1xQ4fJWGuwbSYc2DuuPUXMn+yQd0RTmSsfYrpWde4EZDPd4hJuV0
	 bPBPu29CeDPaicPO7xEtjhRitu9eHRerw9wNwkSKaGiadYnKInCgwQ4yc3oLUwXCy3aXk
	 fJtke/LXz4lZ98wy/yn9WFmLkfzWUNCaeNaqf8hanpmQSjkUm2eYPxS4KihBldtfeo5nY
	 5wr5Mz6GvpzJYE6HSFYBh2ZmvNklNI7aQrwde1VC8GskZ2EJeNviQqVrTuEmmhIaKeu1V
	 LDo2hp/LmlIBmrSOJtLyL/7B5fQMIcb/WXuW3+4BC1EfiKPWTliPH4h3CuYlHvR0n9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ytp881kt;
	arc=none smtp.remote-ip=209.85.218.47
Received: from mail-ej1-f47.google.com (mail-ej1-f47.google.com [209.85.218.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4EB94606A31A
	for <linux-btrfs@vger.kernel.org>; Sun, 27 Dec 2026 16:48:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4EB94606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ytp881kt
Received: by mail-ej1-f47.google.com with SMTP id a640c23a62f3a-c4d28f75d62so619368066b.0
        for <linux-btrfs@vger.kernel.org>; Sun, 27 Dec 2026 08:48:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798390137; x=1798994937; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:sender:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4Zc4QBJh6yw01r6S5y3RaxhB95JgZUSI21YtzyAXMy4=;
        b=Ytp881kt1rSdbPY+VyJwMWcGY82QmFJkT0xdw3XZ3I0OLyDdANh0JxnKoR8Sc8RYY0
         sJhoO+2+jpylgGXMUD0ObTPHzfqBT3xIogRhZDNynKICxT5gmJsmfH6XXKsLA3AnCWuH
         nySiaWc4sd+vkLbAgyXHkIwQ1BWabbOeMVKN+aKAB9uitK6PKmmnjOBpeZgrXbJwcLJz
         iZ8zPj/CBQpCC5VdayRCOJYhUdS4dAbb3zM2mqssv1iib+P4gcMWViZWpIkEdAhAkMRT
         XVfQ9me0wyZfAOuFpTESR6+KrsAckxNVrtONBakXGtZFk1LUfZk560CQEfiRF2JvMlJq
         BKZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798390137; x=1798994937;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:sender:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=4Zc4QBJh6yw01r6S5y3RaxhB95JgZUSI21YtzyAXMy4=;
        b=2NS2eikV8S3p0Gx70zYou4PO4xBJx3ffaisabiI7PCfBiC9miERgtgwPjiJBKwp1sa
         9mPYuHZK2MYZUWjRj6BL/bhOS1/d9t0WPnZforSlBjMfZtj8KvyLy5tV3kh2gON56fBy
         Fpk5SrGJsKT5Mcs4hvBv20hq3UnGRerDk3NzkOPZFUMPCwlfh3mKhbFWmjyrBQoe6Rmz
         ME0AJWbMlWrROViRBUFYs0HWA1yd4vE1X2/h18ndNRdda1dzD3NqxjLBErxaMHyEs9Vj
         lde+uQbv9S3RyVwuo06d3I1BQ7oGvAeDiOGHo9B4RhazvLatn1e5jes1NDLgzyLHtQ1N
         EEOw==
X-Forwarded-Encrypted: i=1; AL+hErE8OSPt7z57Lq3CoEe6qhlLWLacixBhbU31YU211VVZjKNHxWjROUg13McJTTJvJ5SGalv7qL9RzmOlnA==@vger.kernel.org
X-Gm-Message-State: AB4q+uEFKUXKELXexQZkcWayeCZCchgfLeLYv8BWWYRnvsdEfp8ASA3s
	nGqmG/BBr54h6UYJWXAfwLzxh6a0GyA0xCHLL+IbzNdpttzNaUgNWTQb
X-Gm-Gg: AZFdTZczY/Rv1ntVtPWK/U0OYDXRstiohbGlOHwP5dR3qi742EflAIqPS6UPLKTuLoU
	TIpGFI1XTDqnV9iifpCzuGRgTT7hWdHVFSgqSgxGjPZ+Dxu7BH735w4tF6u7HDvDv3gkDkQVY2b
	Hz3TEvXNkD6UXuMFFi69+XZstVppp2LPYPn74DG9E0XKvAgorIUQWva9MdGcx6jNSfIqKHthZKv
	qeec3kxTXvQpiD4uJaK1dm1h+u7X49qqLA7B9/uXNMNZmLkE+cgrFeaW9/mxSxX8TFYdFrZUBJa
	0HMBlUGVlWxCWHKBKaaw6KmC4YONS3uWDPSwIhFnaAecjXgsuiUhgFVcUhu5EU8g6SPVJLcAXqH
	LhptZ6JYKT59VlKxZLmjLyxj6VxcTWANUOS8ngGIOe3E7WVoXdzBfKgIssBMGTrTjQOYhuVQoJh
	DCu1/kCV7eQuYTF4Bevg689100zeNXk4oZG44zqBxchyZQFyL7tQqpkui6293BKIP69DIhdGlSF
	xfpVqMsNeHt3fJKWDqKhnQy6DEx/nli6NwiECwNyZf8jPZ/Y7VyagLYLG5fmD97lSQjItQ3QRbg
	wR8qjnSdrj/6W+wlsh96oVaQscCZYoXnaEo/uLu3kcJ5aaEWqZwZAUuV+TQ=
X-Received: by 2002:a17:907:d9f:b0:c4d:28ba:f221 with SMTP id a640c23a62f3a-c59ea82ef8dmr966735766b.42.1798390136405;
        Sun, 27 Dec 2026 08:48:56 -0800 (PST)
Received: from [127.0.1.1] ([2a01:799:3a1:9700:ead0:13d8:8ba9:8075])
        by smtp.googlemail.com with ESMTPSA id a640c23a62f3a-c599a6376e8sm708071366b.58.2026.12.27.08.48.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 08:48:54 -0800 (PST)
Sender: Torstein Eide <torsteine@gmail.com>
From: Torstein Eide <torsteine+linux@gmail.com>
Subject: [PATCH v4 0/7] btrfs: keep raid56 P/Q correct on the dev-replace
 target
Date: Sun, 27 Dec 2026 17:48:39 +0100
Message-Id: <20261227-btrfs-raid56-replace-parity-v4-0-223b14e5e1eb@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/43OwW6DMBAE0F+JfO62trEJ5NT/qHrwmnVwlQBau
 yhRxL8X0wvqIepxRqOneYhEHCmJ0+EhmOaY4jiswbwchO/dcCaI3ZqFlrpWWivAzCEBu9jZGpi
 mi/MEk+OY7yANYYOucdYGsQoTU4i3Tf/4/M3pG7/I50KWBbpEgOwG35dqw9/CyDDQLZdBH1Me+
 b79m1WB/ndlVqCgtXWFqDBIKd/PVxcvr368inJl1nurem5pkNC1rQlGKgqh/WtVe8s8t6rVkoT
 WHo9Sh8burWVZfgBp4FuNkQEAAA==
X-Change-ID: 20261221-btrfs-raid56-replace-parity-04eb8ba8a55f
To: David Sterba <dsterba@suse.com>, Chris Mason <mason@kernel.org>
Cc: Qu Wenruo <wqu@suse.com>, Christoph Berliner <caberliner@gmail.com>, 
 linux-btrfs@vger.kernel.org, Torstein Eide <torsteine+linux@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openssh-sha256; t=1798390133; l=7230;
 i=torsteine+linux@gmail.com; s=default; h=from:subject:message-id;
 bh=Epbbe3GPgfDyrmv6TKphgn89XdEJfeGrKod6WTnKKLc=;
 b=U1NIU0lHAAAAAQAAADMAAAALc3NoLWVkMjU1MTkAAAAgsfpyQ6/6xYu5ckCOVCuyVpNp+JWsW
 +06rv7xdGhnfB0AAAAGcGF0YXR0AAAAAAAAAAZzaGE1MTIAAABTAAAAC3NzaC1lZDI1NTE5AAAA
 QMAs2wM6MdfNKVNaSrg9RRqhOLr3ETW79UQHS/KtKdClMdGfGxoF/wLFvcbCd0Y8Y6OSPbI8YqK
 T0IxKlV+ncQg=
X-Developer-Key: i=torsteine+linux@gmail.com; a=openssh;
 fpr=SHA256:DggMlMJPRKf/Qor1XZYXI/W6wDjoRHLgBF+kDBvUizg

Problems
=======

After a RAID5/6 dev-replace, P/Q can be wrong for the new device. If
another device fails later, files with csums are lost. This happens in
three cases, each with a short script in its patch:

- A write during the replace sends only its new sectors to the target
  (patch 2).
- A write after the replace uses old content of the source from the rbio
  cache (patch 3).
- Free sectors are not copied, but P/Q cover them (patch 6). Christoph
  reported this.

Patch 7 fixes a different problem, with all profiles. At the end of a
replace, btrfs blocks new bios and waits for the ones in flight. A data
bio in flight can need to read metadata first, so the replace can hang
forever.

Patch order
===========

Patch 1 must come before patch 6. With the wrong full stripe length, patch
6 would skip free sectors after a balance converts to RAID56. 
Patch 4 is an independent fix. 
Patch 5 is only refactoring for patch 6. 
Patch 7 is the hang fix.

Known limit
===========

Without a csum, a sub-stripe write cannot see that the source has wrong or
old content. Patch 2 sends that content to the target, as the new P/Q is
calculated from it. This can overwrite a good copy on the target:

- With "replace -r", which rebuilds the target from P/Q, if the source has
  silent corruption. for-next keeps the good copy if no device is missing,
  so this series makes that case worse.
- Without "-r", after a write error of the source (seen by Christoph).

To keep the target content is not safe either. If the source has old bytes
in preallocated sectors, P/Q does not match the target. New writes to the
same full stripe are then lost if another device fails.

A better fix for "replace -r" may be to make the RAID56 block groups of the
source read-only until the replace ends, and to allocate new chunks on the
other devices. The cost is free space: an almost full filesystem would get
ENOSPC. That can be a later series. 

Testing
=======

Tested in a VM, raid5 on 3 devices and raid6 on 4: replace a device of a
sparse filesystem while files are preallocated and partly written. The
target starts with random bytes. "Before" is for-next at bd31419c44f2.

  Full stripes with wrong P/Q:

              before         after
  raid5       256 of 2365    0 of 2814
  raid6       236 of 2055    0 of 4540

  Files with wrong content when other devices are missing after the
  replace:

              before         after
  raid5       5 of 100       0
  raid6       31 of 77       0

The load is random, so the totals differ. The table shows one round. The
P/Q test ran five times with this series, always with 0 wrong stripes. The
files test ran two times before and at least three times after: each round
lost files before, and none after.

The new fstests btrfs/371-376 [1][2] pass. 
377 fails, it is the known limit with "replace -r". 
The fstests replace and scrub groups pass, except btrfs/282, which also fails without this series in this VM.

One more test fails, with and without this series: if the target fails
during the replace, a later scrub corrects one error.

There is no test for a RAID56 chunk that is not aligned to a full stripe.

[1] https://lore.kernel.org/fstests/20261224115438.876450-1-caberliner@gmail.com/
[2] https://lore.kernel.org/fstests/20261224-btrfs-raid56-replace-tests-v1-0-297c2ded347d@gmail.com/

Patch 7 was tested with many replaces while files are read, with delayed
metadata reads and dropped caches. Runs which hung:

              before     after
  raid1       3 of 3     0 of 4
  raid5/6     3 of 4     0 of 8

A raid1 run has 20 replaces, a raid5/6 run has 10. Two raid5/6 runs with
the series reached the time limit after 7 and 8 replaces on a loaded host,
without a hang.

Credits
=======

Patches 2-4 are from Christoph, split from one patch. Patch 6 contains the
commit before the copy, also from Christoph. Patch 7 is from Christoph.

---
Changes in v4:
- Move the full stripe length fix to the top, add Reviewed-by (Qu).
- Patches 2, 3 and 6: new messages with an example and a script, without
  sections (Qu).
- Patch 2: no bio_list_lock for P/Q (Qu).
- Patch 3: show why the rbio cache has to be dropped (Qu).
- New patch 4: the frozen block group fix, split from the v3 patch 3.
- New patch 5: own function for RAID56 data stripes (Qu).
- Patch 6: squash the commit before the copy, v3 patch 3 (Qu).
- Patch 6: do not search for extents past the end of the block group
  (Sashiko).
- Patch 6: handle free sectors like data without a checksum, so the shared
  scrub functions do not change.
- Patch 6: do not copy free sectors of RAID5 on 2 devices and RAID6 on 3,
  which are mirrors.
- New patch 7: fix a hang at the end of a replace (Christoph).
- Rebase on btrfs for-next, bd31419c44f2.
- Link to v3: https://patch.msgid.link/20261224-btrfs-raid56-replace-parity-v3-0-0eb557702f85@gmail.com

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
Christoph Berliner (4):
      btrfs: raid56: write all data sectors to the dev-replace target
      btrfs: dev-replace: drain bios and drop the rbio cache at the switch
      btrfs: scrub: fix frozen block group leak when dev-replace fails to commit
      btrfs: dev-replace: block data bios first when switching the devices

Torstein Eide (3):
      btrfs: fix full stripe length of the first new raid56 block group
      btrfs: scrub: split raid56 data stripes from the simple mirror path
      btrfs: scrub: copy free sectors of raid56 data stripes on dev-replace

 fs/btrfs/bio.c         |  31 +++++++----
 fs/btrfs/dev-replace.c |  53 ++++++++++++------
 fs/btrfs/dev-replace.h |   9 +---
 fs/btrfs/disk-io.c     |   6 +--
 fs/btrfs/extent-tree.c |   4 +-
 fs/btrfs/fs.h          |   5 +-
 fs/btrfs/messages.c    |   1 +
 fs/btrfs/raid56.c      |  16 +++---
 fs/btrfs/raid56.h      |   1 +
 fs/btrfs/scrub.c       | 144 +++++++++++++++++++++++++++++++++++++++----------
 fs/btrfs/volumes.c     |   3 --
 11 files changed, 195 insertions(+), 78 deletions(-)
---
base-commit: bd31419c44f2e448345b959c53f709ae31a42407
change-id: 20261221-btrfs-raid56-replace-parity-04eb8ba8a55f

Best regards,
--  
Torstein Eide <torsteine+linux@gmail.com>

