Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798409660;
	b=gIy/k2fNd4xEFKpn2/NlcY0R99DaIbkEKSS9RgirtRIsrrxE0DHsdjhAgXh+XGnPmkq+
	 vc6OxD+tb1EK5N/CBqQ28UyTAXlFnyWpYG7dHqCh3ijrguYhrLKAWBXb0KPfiN8BFS8yj
	 uqSSLLwKhkR68g6MnSZWB+pnlTYIZTprJ5e2G8m+NJKG58XxS+ZSQJ8IIqO90GnRgyMjC
	 BgcWfFvMlX7VSGcPPooZXprBLEKU+EeTZuBBToSLwXZyO7qbORQ8R6nZ6Zu00igngdgdf
	 8yZBXJjmyjPObaycPYpEUwIoe8bGBuN6ByMvZIcg4bagV0ZGoQ7adt3SNjL6zOHSKHw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798409660;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Sender:Message-ID:Date:MIME-Version:User-Agent:Reply-To:Subject:To:Cc:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=rIcGRiWEMBMlF/AUnLOoADnY1QU1BuFa8pC73NmqDZY=;
	b=tpnzzj4HsEaovWQ/fmsTUXFgj37w3oOnZrT1T/uWbgPAg+houfycy1dr1Bjkzpu8Zc7Z
	 f3Lju/d+hRAauBnMEyxIgGKRBTFIvEJ6EmKVQh6ni9dYkqbXPF9WNECEkVk7n9Jbt+ejh
	 Ajq9+WWJg6m5xUG9ZPFtohHOGUdrc4oaLK6LuxiOWN+E6Z2FfUkODmTuvT1i6OcPKbtZR
	 RYSYkk1TKaNKpn7k9oymlyQPB46mQroElcqJ8SxYQ01pv1+ANAL4K5n2Fs5lD64hNGpDn
	 l0Cs/dZk840n4NuQCUrYLMmtJhFNY1Xf5I1gRElmC7mO1RNNttlBiPskcuG8sptSgRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=e5aqCKdE;
	arc=none smtp.remote-ip=209.85.218.49
Received: from mail-ej1-f49.google.com (mail-ej1-f49.google.com [209.85.218.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71964606A31F
	for <linux-btrfs@vger.kernel.org>; Sun, 27 Dec 2026 22:14:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 71964606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=e5aqCKdE
Received: by mail-ej1-f49.google.com with SMTP id a640c23a62f3a-c59da68672dso748778566b.3
        for <linux-btrfs@vger.kernel.org>; Sun, 27 Dec 2026 14:14:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798409659; x=1799014459; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:reply-to:user-agent
         :mime-version:date:message-id:sender:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rIcGRiWEMBMlF/AUnLOoADnY1QU1BuFa8pC73NmqDZY=;
        b=e5aqCKdEpqhOmB5OSmN+4GNmoFU0VaZODzJZjovXBWeDur63ipFD9Aq9rTR1uq6QxO
         A+5gfIVF+MhMe9VzZ3IrhFwJ7Cl5oQpPIowASDekoQJEFxuDDcrmbnCx6QxnmYOayjns
         +UEDNBxtywM0W50VDF8gqJBkrGlIWsWD6Ayxw+663Ami7brQ9464w3v786UdRe7T9Z+Y
         cAOS0E+Tw1Xq5+gfzqhz14Rn1n0sHD+/YB3jBpuzJvsFfytwgP46jVyc577GVEuwTcb3
         Bt3Ze6jwV1NVf9BDphRfNcv9fvYLJ0SwsjDhBQEcY6PG5FKoH80KoamskSdsy+xcJ4wZ
         TrlQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798409659; x=1799014459;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:reply-to:user-agent
         :mime-version:date:message-id:sender:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=rIcGRiWEMBMlF/AUnLOoADnY1QU1BuFa8pC73NmqDZY=;
        b=Cmk1MigykSvFdc94/Qr+rRP0gsjpNSKBn2aPLRttupkYWuLBncuOUNDu+EJT89Uypr
         S4SRN8bh5PcBO1WhPpdo7Hqqv7vWOgx49rTi7c/jC8jOZSdyzQNlr3Ep+5owd2b6NQs7
         U5M4B5g3wpUroP0u0DBcg35xQiPDGKEhd4W3mYjCLAEJvekugiAZlm1LKhbPm3Zy2Yd1
         rQVD3mbp1Uqj247xJLLyA9QhTHX0d5R0ThpCrgSCYEWiSqKQcnelYilcp42u6EVYB5oW
         lT6e75MlBb41VaLjgWA5bPYFKapzazlTt+lMYxe/QKyTbaMADktXtv64v1nUXOrryLRq
         CbLA==
X-Forwarded-Encrypted: i=1; AL+hErEV4eYEcU41ItPSz4XjEvAm3f432Xnin+b8wI+FhIuOQCALSdpV8blFvxar4jvXZs9cj2ZhWWsEiYXoQQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uHy5FeJXUYti0LfyxECjOGLY2n+ah5XcUvYLgiRRfbG9GGPLxnc
	2l1+mbkZfHw/sF8DdDZrEuP6tFr4okK0slQapbGniSD7i+BQnZBJoHvq
X-Gm-Gg: AZFdTZdD1qVxmqs5qEJEEhdGTJ0GpiOAbl6dDDdLCS1OSlKPFEdVKavoc0FPUUFbStB
	/mjNIuf8Pj/wb0NV+YGsajA0mzvTbaE7y7aHyFPWaXZv++6qnuVAof51CVIlNiUKD/NfI9J08/Q
	jadUDgmiP4mitnFvys848WcNUsYdgxofs+J+xDVCT0QGskkEvJDgaBIqRoyTg+25DGNJGyW/ZUZ
	ayfeBJydtaFPafTgFeQxf2h1Eb0M+gD8bn2UUGLZpa2nrqzcuzxPJngkHO4i9KcXgLoKrOzPL+S
	N2qH6uwhsQqHBVk32DAJ+eWWsr1IpnKrZL82TPDOVh9GxlSoHDX6+NQhnZAdy1+/FMv4f+yR/LQ
	wbx8+hVMwZ73a/1X6cWiBWa5R/4eBx7eoNQfQTJcoJtcCL1DCCavAIiiuxrjdclMM0wagGp7nL+
	6hzxHGO7x8yfZSbA25woPEMVwPi5yIUS9DBHtt2+c1eiOpJFKD4vticJhCy0v+VG25FG2GkzF13
	8W03JNSswNL8XpYGXnAeHFYb51Tic5lZD/DIueKnFf8HAzuL136VNGEOmb+sjLkOKy5skil0rZZ
	HW8cQLsd1outzP78v2ZoBcrD7jSZ8bt1PRa87tMNwpbVildpgrfWK6ey3O1395C8WYlJX00eAB6
	5nea6mOKPTPVgO5/uKGnEbT2HveM=
X-Received: by 2002:a17:907:d89:b0:c53:c75d:762f with SMTP id a640c23a62f3a-c59ea931ae0mr1068822166b.43.1798409658616;
        Sun, 27 Dec 2026 14:14:18 -0800 (PST)
Received: from ?IPV6:2a01:799:3a1:9700:8075:7832:a57e:1fb6? ([2a01:799:3a1:9700:8075:7832:a57e:1fb6])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a660d0asm711997566b.83.2026.12.27.14.14.14
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 27 Dec 2026 14:14:17 -0800 (PST)
Sender: Torstein Eide <torsteine@gmail.com>
Message-ID: <31fee662-85c6-47ba-b777-4e85a92153a7@gmail.com>
Date: Sun, 27 Dec 2026 23:14:10 +0100
X-Mailing-List: linux-btrfs@vger.kernel.org
List-Id: <linux-btrfs.vger.kernel.org>
List-Post: <mailto:linux-btrfs@vger.kernel.org>
List-Help: <mailto:linux-btrfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-btrfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-btrfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-btrfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Reply-To: torsteine+linux@gmail.com
Subject: Re: [PATCH v4 0/7] btrfs: keep raid56 P/Q correct on the dev-replace
 target
To: David Sterba <dsterba@suse.com>, Chris Mason <mason@kernel.org>
Cc: Qu Wenruo <wqu@suse.com>, Christoph Berliner <caberliner@gmail.com>,
 linux-btrfs@vger.kernel.org
References: <20261227-btrfs-raid56-replace-parity-v4-0-223b14e5e1eb@gmail.com>
Content-Language: en-US
From: Torstein Eide <torsteine+linux@gmail.com>
In-Reply-To: <20261227-btrfs-raid56-replace-parity-v4-0-223b14e5e1eb@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Den 27.12.2026 17:48, skrev Torstein Eide:
> Problems
> =======
> 
> After a RAID5/6 dev-replace, P/Q can be wrong for the new device. If
> another device fails later, files with csums are lost. This happens in
> three cases, each with a short script in its patch:
> 
> - A write during the replace sends only its new sectors to the target
>    (patch 2).
> - A write after the replace uses old content of the source from the rbio
>    cache (patch 3).
> - Free sectors are not copied, but P/Q cover them (patch 6). Christoph
>    reported this.
> 
> Patch 7 fixes a different problem, with all profiles. At the end of a
> replace, btrfs blocks new bios and waits for the ones in flight. A data
> bio in flight can need to read metadata first, so the replace can hang
> forever.
> 
> Patch order
> ===========
> 
> Patch 1 must come before patch 6. With the wrong full stripe length, patch
> 6 would skip free sectors after a balance converts to RAID56.
> Patch 4 is an independent fix.
> Patch 5 is only refactoring for patch 6.
> Patch 7 is the hang fix.
> 
> Known limit
> ===========
> 
> Without a csum, a sub-stripe write cannot see that the source has wrong or
> old content. Patch 2 sends that content to the target, as the new P/Q is
> calculated from it. This can overwrite a good copy on the target:
> 
> - With "replace -r", which rebuilds the target from P/Q, if the source has
>    silent corruption. for-next keeps the good copy if no device is missing,
>    so this series makes that case worse.
> - Without "-r", after a write error of the source (seen by Christoph).
> 
> To keep the target content is not safe either. If the source has old bytes
> in preallocated sectors, P/Q does not match the target. New writes to the
> same full stripe are then lost if another device fails.
> 
> A better fix for "replace -r" may be to make the RAID56 block groups of the
> source read-only until the replace ends, and to allocate new chunks on the
> other devices. The cost is free space: an almost full filesystem would get
> ENOSPC. That can be a later series.
> 
> Testing
> =======
> 
> Tested in a VM, raid5 on 3 devices and raid6 on 4: replace a device of a
> sparse filesystem while files are preallocated and partly written. The
> target starts with random bytes. "Before" is for-next at bd31419c44f2.
> 
>    Full stripes with wrong P/Q:
> 
>                before         after
>    raid5       256 of 2365    0 of 2814
>    raid6       236 of 2055    0 of 4540
> 
>    Files with wrong content when other devices are missing after the
>    replace:
> 
>                before         after
>    raid5       5 of 100       0
>    raid6       31 of 77       0
> 
> The load is random, so the totals differ. The table shows one round. The
> P/Q test ran five times with this series, always with 0 wrong stripes. The
> files test ran two times before and at least three times after: each round
> lost files before, and none after.
> 
> The new fstests btrfs/371-376 [1][2] pass.
> 377 fails, it is the known limit with "replace -r".
> The fstests replace and scrub groups pass, except btrfs/282, which also fails without this series in this VM.
> 
> One more test fails, with and without this series: if the target fails
> during the replace, a later scrub corrects one error.
> 
> There is no test for a RAID56 chunk that is not aligned to a full stripe.
> 
> [1] https://lore.kernel.org/fstests/20261224115438.876450-1-caberliner@gmail.com/
> [2] https://lore.kernel.org/fstests/20261224-btrfs-raid56-replace-tests-v1-0-297c2ded347d@gmail.com/
> 
> Patch 7 was tested with many replaces while files are read, with delayed
> metadata reads and dropped caches. Runs which hung:
> 
>                before     after
>    raid1       3 of 3     0 of 4
>    raid5/6     3 of 4     0 of 8
> 
> A raid1 run has 20 replaces, a raid5/6 run has 10. Two raid5/6 runs with
> the series reached the time limit after 7 and 8 replaces on a loaded host,
> without a hang.
> 
> Credits
> =======
> 
> Patches 2-4 are from Christoph, split from one patch. Patch 6 contains the
> commit before the copy, also from Christoph. Patch 7 is from Christoph.
> 

Sashiko findings on v4, no code change planned:
https://sashiko.dev/#/patchset/20261227-btrfs-raid56-replace-parity-v4-0-223b14e5e1eb%40gmail.com

2/7 High: correct, this is the known limit. It also applies to data with
checksums in mixed block groups (from the code, not tested).

6/7 Low: correct, the cost is small.

7/7 Medium: correct, but not worth a second waitqueue.
> ---
> Changes in v4:
> - Move the full stripe length fix to the top, add Reviewed-by (Qu).
> - Patches 2, 3 and 6: new messages with an example and a script, without
>    sections (Qu).
> - Patch 2: no bio_list_lock for P/Q (Qu).
> - Patch 3: show why the rbio cache has to be dropped (Qu).
> - New patch 4: the frozen block group fix, split from the v3 patch 3.
> - New patch 5: own function for RAID56 data stripes (Qu).
> - Patch 6: squash the commit before the copy, v3 patch 3 (Qu).
> - Patch 6: do not search for extents past the end of the block group
>    (Sashiko).
> - Patch 6: handle free sectors like data without a checksum, so the shared
>    scrub functions do not change.
> - Patch 6: do not copy free sectors of RAID5 on 2 devices and RAID6 on 3,
>    which are mirrors.
> - New patch 7: fix a hang at the end of a replace (Christoph).
> - Rebase on btrfs for-next, bd31419c44f2.
> - Link to v3: https://patch.msgid.link/20261224-btrfs-raid56-replace-parity-v3-0-0eb557702f85@gmail.com
> 
> Changes in v3:
> - Add patch 4: fix the full stripe length after a convert (Sashiko).
> - Patch 2: reschedule while the rbio cache is dropped (Sashiko).
> - Patch 5: stop at the end of an unaligned chunk (Sashiko). The v2 fix
>    for this was not complete.
> - Patch 5: warn about free sectors which cannot be read (Sashiko).
> - Describe the limit with "replace -r" (Christoph).
> - Link to v2: https://patch.msgid.link/20261223-btrfs-raid56-replace-parity-v2-0-d994f401eff9@gmail.com
> 
> Changes in v2:
> - Add patches 1-3 from Christoph: writes during a replace.
> - Commit before the copy, so new data is not overwritten (Sashiko).
> - Clear the error of a free sector after a good rebuild (Sashiko).
> - Do not write past the end of an unaligned chunk (Sashiko).
> - Reuse queue_scrub_stripe(), which also keeps cond_resched().
> - Rebase on btrfs for-next, 67ba1c63e68b.
> - Link to v1: https://patch.msgid.link/20261221-btrfs-raid56-replace-parity-v1-1-9563bb1bf000@gmail.com
> 
> ---
> Christoph Berliner (4):
>        btrfs: raid56: write all data sectors to the dev-replace target
>        btrfs: dev-replace: drain bios and drop the rbio cache at the switch
>        btrfs: scrub: fix frozen block group leak when dev-replace fails to commit
>        btrfs: dev-replace: block data bios first when switching the devices
> 
> Torstein Eide (3):
>        btrfs: fix full stripe length of the first new raid56 block group
>        btrfs: scrub: split raid56 data stripes from the simple mirror path
>        btrfs: scrub: copy free sectors of raid56 data stripes on dev-replace
> 
>   fs/btrfs/bio.c         |  31 +++++++----
>   fs/btrfs/dev-replace.c |  53 ++++++++++++------
>   fs/btrfs/dev-replace.h |   9 +---
>   fs/btrfs/disk-io.c     |   6 +--
>   fs/btrfs/extent-tree.c |   4 +-
>   fs/btrfs/fs.h          |   5 +-
>   fs/btrfs/messages.c    |   1 +
>   fs/btrfs/raid56.c      |  16 +++---
>   fs/btrfs/raid56.h      |   1 +
>   fs/btrfs/scrub.c       | 144 +++++++++++++++++++++++++++++++++++++++----------
>   fs/btrfs/volumes.c     |   3 --
>   11 files changed, 195 insertions(+), 78 deletions(-)
> ---
> base-commit: bd31419c44f2e448345b959c53f709ae31a42407
> change-id: 20261221-btrfs-raid56-replace-parity-04eb8ba8a55f
> 
> Best regards,
> --
> Torstein Eide <torsteine+linux@gmail.com>

