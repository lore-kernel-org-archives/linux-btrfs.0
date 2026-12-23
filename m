Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798029872;
	b=czC51xx/YMuoqTDLSiuKq9rNWG2HHJdDz+LX+kU4GEP1SO3JRO8QtZMD206YBhbFceKf
	 Fgf+TMfTw4xXAcf7wo7aoFE0auBPLhfrlHjhIHH1qBRkQQ0taBHs5GODMZxWmnVRhl/9G
	 KXIzVZ+lGgnAmbzR+yLVeCP0R6Qj04xUfrCa5Q7btPRTHh/GWkYowSugbDsv7P61X/h7e
	 bXeH2ZHCDdqsp5bJjpV5SSQ16fGl7jA3egx14XEeWNosz4sMZ7hgkf5XUWL5ISDJ0XoZH
	 bvWw2bTz89tWYBjhgfcwuv0J1Xm22B628NG6YNf3It9nn9HW0ECE1bDdU0qoLHLbwEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798029872;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Sender:From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=Zf1hEVa6CzZClOUTB0q15PkmuJwQ4ZO9C6m46WsOeu4=;
	b=M/ysYpeFf9HZ1bsEZ/QzsBb7fA4S8KQqsEam0Dz/rcpm60nsCMmfRqcim4uRxWh3nuS2
	 6+42D93ioIbDa/wasEen7wHHLNbW3Ffq3Okk7wUzvL8aHcFDyc17n7KxwB3OjiP88f1l4
	 FsZdntEpQnJlMzudaxWN/XVoBc+dzTQu6EnnmbufpV0Ib5YUZzDrKj3De88/cJhqBnL+m
	 GpFzNI2Yyt3TJywOQeZqz9AFsc7gTOSALb0D8yAQUfMJuleYvg2CIwc100yO5ZH6Izfmg
	 YUjU0NDNvIsugKb2tFboVpN2p9SVIEkjYp1HqNUz91LPMUk7cau1+UrxDB1Jg2fybRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HEHo5Shh;
	arc=none smtp.remote-ip=209.85.208.54
Received: from mail-ed1-f54.google.com (mail-ed1-f54.google.com [209.85.208.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1DC6E606A31F
	for <linux-btrfs@vger.kernel.org>; Wed, 23 Dec 2026 12:44:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1DC6E606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HEHo5Shh
Received: by mail-ed1-f54.google.com with SMTP id 4fb4d7f45d1cf-6d3b66201ceso1337543a12.1
        for <linux-btrfs@vger.kernel.org>; Wed, 23 Dec 2026 04:44:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798029870; x=1798634670; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:sender:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Zf1hEVa6CzZClOUTB0q15PkmuJwQ4ZO9C6m46WsOeu4=;
        b=HEHo5ShhHWyORTXtvRDtCLXtnC2FKPoKchaWCeScDlqNUFqOKoxWspb8EE887j8UHE
         9VNYSuYxKdpbFWIG73uwVubue8XbC1uCtQdi8Krj3Likg2mEekJNm8ghklDcPtbe5XWk
         N4Rtv9eg4oMg42GSYKB1Av7g8+XmK6TmkC0UC6tgSjE9HyS6dEIWb82aoLY+16M7Ukoq
         5XXSBZJtQ7brF6gsiYDhDlmd2U9Kl4ELuvZuI49H6a4cel5UF3C6R3EYhcwc0/uLZMXX
         zfcY7Yl+J5paMlNf1QSz4doZ3WqqqiSq0wuDn3A/wxyd2loB0ueX8ok06Sh710wcCSFI
         g4oQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798029870; x=1798634670;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:sender:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Zf1hEVa6CzZClOUTB0q15PkmuJwQ4ZO9C6m46WsOeu4=;
        b=YlRw4ai/2r/Wro6Ee4JULCoQ2NCZYmjyWdjbDGJSpdaSJ/4z4h6G1ug/hj6kb7cNWa
         CrTvTHm/Q0rVxbZHVjf7JoQXdFKfw8ok+Cy7woqj4OVHdMrJ2qR/bHHzREalgoOnxFah
         u4n9kNtsur0kpQj0XnjGeYr86JIYqiz9rdTO2wVhGPlN1EJygvvOgL0IyWzZ4aDCrKB8
         sBPNxdFPUMJfESHSu2e3SdnDtxUpbest/47wVDkNKE0ZWDvnNisHwSqifTXa14OGWJNd
         lNaKwiTFrEAETq8Nr8ZVhzoN7lL8//AYTN6NFpPQfoMlyAUgoake1J24fODcqtJeguF1
         JV1Q==
X-Forwarded-Encrypted: i=1; AL+hErEdHzXwtuLQn7PPeTg5qYEt0f8iQ13EMJKs7GTU6Ap6SHuQ+q/BGEQJjCdyljXh7DjTk6Tqs4SDHrbeuA==@vger.kernel.org
X-Gm-Message-State: AB4q+uFwIfD66Bq12gtWkJLzGMO7N8vXToByqmrm8Kt5WnwO25FA5/Cz
	gQSSpgJtsp56NczpftbttLoOWnJ4jWiiEgQBvzCiVOxHyQKEgWLyV+2fsvbhbo2R
X-Gm-Gg: AZFdTZeUMwM3lKkZB5p+AeFEupDXHfi6JXiv5cDMz0zFZ/t73xjAp6/IU5uEV7roA+h
	RgyRahuAPRhKHA28q49hY+SWjDFnzGC6+/iseTi+uZ6PRxu8f87eI6FUgWHd1FUVv4nzo6eijZV
	EKWy5V9TYsHFBWg6xJIZDjmmBd14kfEHnnn60dz5BSgK1FutpKc29OBwHr/WWRmdRhzpbrYWjG8
	1/lNchq1HvG4d7YvDJhxyfo6sd1jQ1gQADgc+9SFJUUjb9vll0+DngjztmOUpO+6vZ/7rD7FwDM
	3SjF380mEpL0ONGQrdA0Y2wMvzf9hdQhDa8ei3R2g1B41qxMzXA8DAWek7jrGwQDnvW4vooNDc4
	xx4hbc7lD8gbmDpCO+cVtNUdxkH20bWQ3+PUPaOJWXBRrqhh6VsyQGzkYmReOEatrO1CkAawyT/
	V9W0K2VkXNeTr/ofkc06zCIK3TuZecIF2KnbEeg2JLircLc2hmU3lFdy7wh853Zumyeuad7FuiD
	mRzABq6+fjqH/5BqjXp0qkKug2nG1MqGJZn8+cBerZQJvPHy/+uMq9eQdF1OfU85Verffb2VxK1
	xYtO4vtiyuOgTIYG7wxUeo0fZWuDZiVducmBePn2U56rJTGLH/bdTSNHbg==
X-Received: by 2002:a05:6402:c9f0:b0:6c6:7d64:4bfa with SMTP id 4fb4d7f45d1cf-6d2ff5e6d67mr3325602a12.23.1798029870234;
        Wed, 23 Dec 2026 04:44:30 -0800 (PST)
Received: from [127.0.1.1] ([2a01:799:3a1:9700:808:8e5a:c793:918f])
        by smtp.googlemail.com with ESMTPSA id 4fb4d7f45d1cf-6ce44824a0csm3570750a12.20.2026.12.23.04.44.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 04:44:28 -0800 (PST)
Sender: Torstein Eide <torsteine@gmail.com>
From: Torstein Eide <torsteine+linux@gmail.com>
Subject: [PATCH v2 0/4] btrfs: keep raid56 P/Q correct on the dev-replace
 target
Date: Wed, 23 Dec 2026 13:44:19 +0100
Message-Id: <20261223-btrfs-raid56-replace-parity-v2-0-d994f401eff9@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/42OQQ7CMAwEv4JyxpAEWgEn/oE42MGhRtBWTqhAq
 H+nKR/gOKvVaD4msQonc1h8jPIgSbp2Ar9cmNBge2WQy8TGW1877x1Q1phAUS5VDcr9HQNDjyr
 5DXbLtCPcYVVFMxl65Siv2X46/zg96cYhF2V5ECYGUmxDU6ZZvo6dQsuvXA6NpNzpe+4bXBH9l
 zI4cLCv6g2Ro2itPV4fKPdV6B7mPI7jF+EycJr5AAAA
X-Change-ID: 20261221-btrfs-raid56-replace-parity-04eb8ba8a55f
To: David Sterba <dsterba@suse.com>, Chris Mason <mason@kernel.org>
Cc: Qu Wenruo <wqu@suse.com>, Christoph Berliner <caberliner@gmail.com>, 
 linux-btrfs@vger.kernel.org, Torstein Eide <torsteine+linux@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openssh-sha256; t=1798029868; l=3227;
 i=torsteine+linux@gmail.com; s=default; h=from:subject:message-id;
 bh=6KNsMKLuj4nfCta/S5IJYS4WiAzeHtvraVlKEctpm/U=;
 b=U1NIU0lHAAAAAQAAADMAAAALc3NoLWVkMjU1MTkAAAAgsfpyQ6/6xYu5ckCOVCuyVpNp+JWsW
 +06rv7xdGhnfB0AAAAGcGF0YXR0AAAAAAAAAAZzaGE1MTIAAABTAAAAC3NzaC1lZDI1NTE5AAAA
 QArcCYnsGYtkyPw+8YoRh6MDaPO+PN0jfKCnY3kx+m+GXXdz8ygmCtc1d8ZWxSSFOr68B6M/hv7
 D7mQPEG/MkgY=
X-Developer-Key: i=torsteine+linux@gmail.com; a=openssh;
 fpr=SHA256:DggMlMJPRKf/Qor1XZYXI/W6wDjoRHLgBF+kDBvUizg

After a RAID5/6 dev-replace, P/Q can be wrong for the new device. If
another device fails later, files are lost. This happens in two cases:

- Free sectors are not copied, but P/Q cover them (patch 4). Christoph
  reported this.
- A write during the replace sends only its new sectors to the target
  (patch 1). v1 did not fix this.

Patch 3 must come before patch 4. Without the extra commit, the copy of
free sectors could overwrite new data. The cost is one more transaction
commit for each RAID56 block group.

The races in patches 2 and 3 come from reading the code. They were
not seen in a test.

Tested in a VM, raid5 on 3 devices and raid6 on 4. The test:

1. Write files, and delete three of every four.
2. Replace devid 1 with a device full of random bytes. At the same time,
   preallocate 1 MiB files and write every second 64 KiB of them.
3. Compare P/Q with the data on the disks.
4. In a separate run, read all files with other devices missing.

Full stripes with wrong P/Q:

              before         after
  raid5       339 of 3771    0 of 5846
  raid6       252 of 3205    0 of 4865

Files with wrong content when other devices are missing after the replace:

              before         after
  raid5       1 of 321       0
  raid6       30 of 247      0

"Before" is for-next at 67ba1c63e68b. The load is random, so the totals
differ. The P/Q test ran five times with this series, always with 0 wrong
stripes. The other numbers are from one run.

Replace tests with a missing source, bad sectors, power cuts, cancel and a
failing source pass. The fstests replace and scrub groups pass, except
btrfs/282, which also fails without this series in this VM.

One test still fails, with and without this series: if the target fails
during the replace, a later scrub corrects one error.

Patches 1-3 are from Christoph, split from one patch. Patch 4 is the v1
patch with fixes.

---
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

Torstein Eide (1):
      btrfs: scrub: copy free sectors of raid56 data stripes on dev-replace

 fs/btrfs/dev-replace.c | 17 ++++++++--
 fs/btrfs/raid56.c      | 14 ++++-----
 fs/btrfs/raid56.h      |  1 +
 fs/btrfs/scrub.c       | 85 +++++++++++++++++++++++++++++++++++++++++++-------
 4 files changed, 96 insertions(+), 21 deletions(-)
---
base-commit: 67ba1c63e68b43b5644fa5cd1050c645952dbc9f
change-id: 20261221-btrfs-raid56-replace-parity-04eb8ba8a55f

Best regards,
--  
Torstein Eide <torsteine+linux@gmail.com>

