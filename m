Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798146504;
	b=OEABtoc69zwNvTvr4mLQLe7cPNtfA++OVMhVIcHbrf22dkhEhcgofsaNvNNcWtuB5tPS
	 MZ6xp88A87PVhgbv8+nQlO90BY5IHRq6MjXOujpr51UHMRTyx0YG7DdH8CJwkwUQCkW1t
	 CnfGV2HK1KdOVMI+o4To3Uaxa+zWE0f2843UAmA1jRvZZlrzKSWF9GgfPX1i3uLrsYaJZ
	 r7XeCoxRUt2Xl8z9OZLV/p21I0jfEMFf+o97rHvGNkmiBIIsJws7wGzfxBpEk3dgoo2VY
	 4u0Fk3ZOD/bMQytobdA+CIuTm9mobxkJb43dWMKx9O4nywikj+alZ17JAWtK9Mt9ZJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798146504;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Sender:Message-ID:Date:MIME-Version:User-Agent:Reply-To:Subject:To:Cc:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=VIRtH4qCZoODHL3sY7q94OLTg/38jMhGBkcfyxJkJIk=;
	b=ltQSs/hqH5TZKdmqMoScYs7BbMmg8ZRgSVpvT/3NNKbGxd33W8mJ2G2Hc5+2mEwryY/S
	 5tojclY5iqsHhKJLTUZnGo4Q4B6EODjNBpeIIPi6SQllfxNv2dpfiBDGJkPDdzEqdD1eV
	 bewUgJ3g9jLQGJ1DQhdefZm/EyxFPTnWze+A7TYbcQLxfiqts/cqYQ25Ba1fbi0rnnPrh
	 ZIhJiNJ1uPNEatUgPlEMBbWcabVj2PkoAacR0a6Hd7ZvGcwNQ/WU7+2LPYAA5vpQQ7WiX
	 f5XPJeexKqvaXkAqs1oqchGm4E/zyu6ulq0VMWkJLhvfRV5774coNSF9K9xOPVQ8bbw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VqPEnujN;
	arc=none smtp.remote-ip=209.85.218.46
Received: from mail-ej1-f46.google.com (mail-ej1-f46.google.com [209.85.218.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 114EC606A326
	for <linux-btrfs@vger.kernel.org>; Thu, 24 Dec 2026 21:08:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 114EC606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VqPEnujN
Received: by mail-ej1-f46.google.com with SMTP id a640c23a62f3a-c59da68672dso480441066b.3
        for <linux-btrfs@vger.kernel.org>; Thu, 24 Dec 2026 13:08:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798146502; x=1798751302; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:reply-to:user-agent
         :mime-version:date:message-id:sender:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VIRtH4qCZoODHL3sY7q94OLTg/38jMhGBkcfyxJkJIk=;
        b=VqPEnujNDhGFvVX4eYN1VMudhFocqdtczeW+UGXr5eMYfUU9+gG/edwSKCKabrKsIh
         MsPl1U1hRe+Sm1IrVjefR1LY4yRiuISbVQIpG80klR/xvyMShEoXAn9plUNPiJRRYBLv
         TeHBWIAJPQabze/PVZwPQYJV9VYqwIGJ8+bINKMM+Cc5eMWfZUFE1IFJfzL33l3X1gev
         6onfK15wPRVUj3PKPLeOXTDwf77ueBRXSb1L3vqbDxQtbNzrTKzD+PDVtYH1aKljW6Yo
         6CmNueLfY8w3PQlID3B2IwafL9VHC6qHfap99wSR9RayWMB7cFsjr/oGfOs6Fw6f4im6
         kNEw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798146502; x=1798751302;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:reply-to:user-agent
         :mime-version:date:message-id:sender:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=VIRtH4qCZoODHL3sY7q94OLTg/38jMhGBkcfyxJkJIk=;
        b=Tz7k4lhKPx/zTM/bst2ryx88xUOYiykR/tnhxlEb+GKtpn1uwPcn0R1VS3MjrqAPd5
         HhJ5vZ+2WlFwSdNZpTzEkKh9H9vlUg6TkEkxVj+Jl9QveX/EgZvk+PxzeS+QROba4Swj
         8Shpv4vARReXlMH/NpT3+YVwsG+H8Sk9SX3zCodVWgkV5ChXvzp+ZAUDKJJpyRSmdK61
         Rv5CYfdkqTzjP7t0e0eYnEsqKoIHvHKfpJBfs1AHBb616ogzKVZOVH/TJ6utQwOIzbkg
         it2UlrkBtJmC/ptlzlvjMmmCqpPm8wphVSqo6AcqxAzNa5WRBZLuGTg7zYdQUiLn6WSH
         tNhw==
X-Forwarded-Encrypted: i=1; AL+hErGlHKLmks1r2HJhIqWWzTXPb/6DsQRSrI1AK6fkB8mfWKpKGh0M0hWL0jqUfb0xXV4o/bHCGO2RSLtNJQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uET2YMAeuaKuo1T5oKPkver16w9PSDq6BIK5OLPAslTbaAz/DC0
	0gZD1nW4rk3GkxgUZ1H7fNdzjcZmNkzaPfLvedaq/WBf0hhmMNs9D70A
X-Gm-Gg: AZFdTZcOfj4evzIaNypfxn9k0yT8i/S2u+xDRHcbHJWrT0RfnyKeAHpDCz2cXsQzw0+
	0YFVzyRvFXB5lTVWrDhjrNcgi06PLpK1UUD6BQuoVlbQ/GtuBtMtNHW1GIHPKRy3RXTC1k/8v8P
	xtw84fjVjLTJK/6oXrGliGTC3d/XZRILKf8eu3HDJgJLrJpCqgfpg9qulR0bGx/JmRurVUtPEqx
	NVpivt+0o01UPnrEDhEJ5GTJ27Tz2bjcfXf+jO5RuAZsMojpLtunEzEetnmEAFwx4b9ExCId+SD
	p6g+6kSN7NLAFpJ/O5Kbl9Affwdk40XCk694iIJpEpWr9ANnPL/sFMggoiyAANghkEhmwgX+AuH
	qkPaeXuFAmEdPWxgStFf+6qXf4eb9tgHMQVX9RtVCNsq7H9Ikynp4hUj0uRBOnTQ59aarN+Gh8S
	a794c+QBUP2A3fTVZGccR2r/mg2re5pkbc2WsIpJjBsBt/CKSY8xUnlRBatd8YTEFi3XK0J14iC
	GR9dfJ/TrMdSzvYvMqaxMDnEnR0vyUd+nCkyWzg+fvMGot1qglgWc3U/loJJk63GOjMR7NPVfqA
	WE5QIccDQJMc4eoZPg80cNnMWPPgSPdL2qOTZGzKv7pl0dVUrrqwvLfgBXTlECJQ9HBrRBRBWBY
	2SfXyJpVexSB5
X-Received: by 2002:a17:907:3e84:b0:c58:7560:6909 with SMTP id a640c23a62f3a-c59ea5fc8f8mr620233466b.2.1798146502109;
        Thu, 24 Dec 2026 13:08:22 -0800 (PST)
Received: from [10.6.0.3] (17.51-174-230.customer.lyse.net. [51.174.230.17])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a6376f3sm466701166b.64.2026.12.24.13.08.17
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 24 Dec 2026 13:08:20 -0800 (PST)
Sender: Torstein Eide <torsteine@gmail.com>
Message-ID: <ace0c96c-facb-4c4c-8856-67028092bd53@gmail.com>
Date: Thu, 24 Dec 2026 22:08:16 +0100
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
Subject: Re: [PATCH v3 0/5] btrfs: keep raid56 P/Q correct on the dev-replace
 target
To: David Sterba <dsterba@suse.com>, Chris Mason <mason@kernel.org>
Cc: Qu Wenruo <wqu@suse.com>, Christoph Berliner <caberliner@gmail.com>,
 linux-btrfs@vger.kernel.org
References: <20261224-btrfs-raid56-replace-parity-v3-0-0eb557702f85@gmail.com>
Content-Language: en-US
From: Torstein Eide <torsteine+linux@gmail.com>
In-Reply-To: <20261224-btrfs-raid56-replace-parity-v3-0-0eb557702f85@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Den 24.12.2026 14:33, skrev Torstein Eide:
> Problem
> =======
> 
> After a RAID5/6 dev-replace, P/Q can be wrong for the new device. If
> another device fails later, files are lost. This happens in two cases:
> 
> - Free sectors are not copied, but P/Q cover them (patch 5). Christoph
>    reported this.
> - A write during the replace sends only its new sectors to the target
>    (patch 1). v1 did not fix this.
> 
> Patch order
> ===========
> 
> Patches 3 and 4 must come before patch 5. Without the extra commit in
> patch 3, the copy of free sectors could overwrite new data. The cost is one
> more transaction commit for each RAID56 block group. Patch 4 fixes a wrong
> full stripe length. With that length, patch 5 would skip free sectors after
> a balance converts to RAID56.
> 
> The races in patches 2 and 3 come from reading the code. They were
> not seen in a test.
> 
> Known limit with "replace -r"
> =============================
> 
> "replace -r" can give the target other content than the source, because it
> rebuilds from P/Q. Without a csum, a sub-stripe write cannot tell which one
> is good. Patch 1 sends the source content, as the new P/Q is calculated
> from it. If the source has silent corruption, this overwrites a good copy
> on the target. Christoph saw the same without "-r", after a write error of
> the source. With "replace -r", for-next keeps the good copy if no device
> is missing, so this series makes that case worse.
> 
> To keep the target content is not safe either. If the source has old bytes
> in preallocated sectors, P/Q does not match the target. New writes to the
> same full stripe are then lost if another device fails.
> 
> Possible next step
> ==================
> 
> A better fix may be to write no new blocks to the source during
> "replace -r": make its RAID56 block groups read-only until the replace
> ends, and allocate new chunks on the other devices. P/Q then stay
> unchanged, also if the replace is canceled. The cost is free space: on an
> almost full filesystem, writes then fail with ENOSPC, unless some block
> groups are made writable again. That can be a later series. Is this the
> right direction?
> 
> Testing
> =======
> 
> Tested in a VM, raid5 on 3 devices and raid6 on 4. The test:
> 
> 1. Write files, and delete three of every four.
> 2. Replace devid 1 with a device full of random bytes. At the same time,
>     preallocate 1 MiB files and write every second 64 KiB of them.
> 3. Compare P/Q with the data on the disks.
> 4. In a separate run, read all files with other devices missing.
> 
> Full stripes with wrong P/Q:
> 
>                before         after
>    raid5       339 of 3771    0 of 5091
>    raid6       252 of 3205    0 of 4704
> 
> Files with wrong content when other devices are missing after the replace:
> 
>                before         after
>    raid5       1 of 321       0
>    raid6       30 of 247      0
> 
> "Before" is for-next at 67ba1c63e68b. The load is random, so the totals
> differ. The P/Q test ran five times with this series, always with 0 wrong
> stripes. The other numbers are from one run.
> 
> A balance from single to RAID5 before the replace gave 4 of 216 wrong
> stripes with v2, and 0 of 218 with this version.
> 
> If a free sector cannot be read or rebuilt, the replace warns and continues.
> P/Q can then be wrong for that sector.
> 
> Christoph sent two fstests for this series. Both fail on for-next and pass
> with this series, three runs each:
> https://lore.kernel.org/fstests/20261224115438.876450-1-caberliner@gmail.com/
> 
> I sent five more, for RAID6, "replace -r" and a source with read errors:
> https://lore.kernel.org/fstests/20261224-btrfs-raid56-replace-tests-v1-0-297c2ded347d@gmail.com/
> 
> 373-376 fail on for-next and pass with this series, three runs each. 377
> passes on for-next and fails with this series. It is the known limit with
> "replace -r" from above.
> 
> Replace tests with a missing source, bad sectors, power cuts, cancel and a
> failing source pass. The fstests replace and scrub groups pass, except
> btrfs/282, which also fails without this series in this VM.
> 
> One test still fails, with and without this series: if the target fails
> during the replace, a later scrub corrects one error.
> 
> Credits
> =======
> 
> Patches 1-3 are from Christoph, split from one patch. Patch 5 is the v1
> patch with fixes.
> 
> ---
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
> Christoph Berliner (3):
>        btrfs: raid56: write all data sectors to the dev-replace target
>        btrfs: dev-replace: drain bios and drop the rbio cache at the switch
>        btrfs: scrub: commit before dev-replace copies a raid56 block group
> 
> Torstein Eide (2):
>        btrfs: fix full stripe length of the first new raid56 block group
>        btrfs: scrub: copy free sectors of raid56 data stripes on dev-replace
> 
>   fs/btrfs/dev-replace.c | 17 +++++++--
>   fs/btrfs/raid56.c      | 15 ++++----
>   fs/btrfs/raid56.h      |  1 +
>   fs/btrfs/scrub.c       | 98 ++++++++++++++++++++++++++++++++++++++++++++------
>   fs/btrfs/volumes.c     |  3 --
>   5 files changed, 110 insertions(+), 24 deletions(-)
> ---
> base-commit: 67ba1c63e68b43b5644fa5cd1050c645952dbc9f
> change-id: 20261221-btrfs-raid56-replace-parity-04eb8ba8a55f
> 
> Best regards,
> --
> Torstein Eide <torsteine+linux@gmail.com>

https://sashiko.dev/#/patchset/20261224-btrfs-raid56-replace-parity-v3-0-0eb557702f85%40gmail.com

- Patch 1 (high): known limit, see the cover letter.
- Patch 3 (medium): the extra commit is intended, see the cover letter.
- Patch 5 (medium): valid, but from reading the code it only copies a
   free stripe that is not needed. Will fix in v4.
- Patch 3 (low, unfreeze): valid, an older bug. Will be its own patch
   with a Fixes tag in v4.
- Patch 1 (low, lock) and patch 3 (low, second wait): valid, but the
   cost is small. I plan to leave them.

Torstein
