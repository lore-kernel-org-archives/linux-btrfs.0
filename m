Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798670428;
	b=vvzx721VWBnre/V7czY66hM2yjutOc1ymL6Sun1qnHHalbgKYuEqI0BPmDwiNQhBXDHx
	 vAUMbnjEnXmq8MAjnOsgcLG6YUG4ZQfamuQ1Aiz4qTH1KzO2UlleIQmrJ/3Gz5hetvqA1
	 pM6XhjS1rbOclLNxwnVnDR745t+lTJjqnSWsUD0sQAam4BO3EsLOfU5B40wXjU5ieOAqn
	 hY1RwqyJwlQKBt9GL28GuHo2XmG2nTyYcWFQhtv//ohgQaErLV/mE0BFdu4bkHt/Gfw0G
	 9XjhCgJxJskjSyhJD8cOHB9+Z4+MmXqnmG1YcQrceUcLaTfFyoGjoh76hL0ctqxL5Ww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798670428;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Content-Language:To:From:Subject:Autocrypt:
	 Content-Type:Content-Transfer-Encoding;
	bh=03YXV43je8EPnwbl1zjy86z0sz2sXofiiVFIDDZ7D9w=;
	b=zeZwZO/roUB683KXHS/7zcSfLXG9dN49wYgQvyM0FwH2TQHeAyR+QC4sbVIoxybJN3om
	 LYGcOinRXFxyXNL7jllIMizHgPMUZLfhMrJ0PXwdZ/Zj0Lv9LaD67HV2dTQCnfZTa7LLs
	 T2XypwBJYXNeq2t69YRmVq61RYws75rVthHc68BxFIbhqI92dpMrDMRIshiJeX+Ts2Bua
	 toPPx8YwZJCp8mWa6GZ/y74LAjeXfOrsMrETbHKSM9Ti5CbeZPigSTWPo7UkNrb1IlPB1
	 9La3agR8yk9Y8VfJuy36KnjAqmJxJ6u8pDHdFqqKJtnZZmBGpFylkPyQU8bebgMrXAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gBHn4lja;
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1869E606A31F
	for <linux-btrfs@vger.kernel.org>; Wed, 30 Dec 2026 22:40:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1869E606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gBHn4lja
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-4f152bd44b5so3785227f8f.1
        for <linux-btrfs@vger.kernel.org>; Wed, 30 Dec 2026 14:40:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798670426; x=1799275226; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:autocrypt:subject:from:to
         :content-language:user-agent:mime-version:date:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=03YXV43je8EPnwbl1zjy86z0sz2sXofiiVFIDDZ7D9w=;
        b=gBHn4ljajy/mzG0gJJQ7m9qcs9JXEnk2LJXhGD04IdBtCsNS7zRD7FuOgbWRwl70tT
         d2vE8xMtClMS+wWj61xqH4CwxV60uHOfUuywsRTmY/IFVKp77xhksrmCHScjBV7WTzTV
         +a/rpF8oO964oRhj00mhCzXbhFSAlBKNctRNQ93PFemFg59OqWnFI4Q7nFWvbboHegEU
         Fje9qRk4z6I+2r+oaZDtafWqdR88adtRUBL6/KT5R5KCcW3qyYolMUzDlMUQmUVn+C1f
         KE8XCen6IykeMpAswS6cBUYagJGRqACAZSfqpQSmfEeBlYhWB3kOMZMvWnygSoLGAuE3
         91iQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798670426; x=1799275226;
        h=content-transfer-encoding:content-type:autocrypt:subject:from:to
         :content-language:user-agent:mime-version:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=03YXV43je8EPnwbl1zjy86z0sz2sXofiiVFIDDZ7D9w=;
        b=YSrTp/uEiJA/rFi7bpM8c5EKe9jckialEY7v+Q0/3CA7i1cPPL6n27mBUFNDjvy2se
         9QSHtMQRrX6mkDdbKiio/FUG8+ZkDYISDg2xJbPNcvRG+pY1jAVYiimuqAj6CUMAhy4D
         SLkNnqfk71xhPsCQEkvPWI5IvqL2OON4X2NmURb6BTA9CtAM8M/ptOtb1cH0Ol/hWecY
         epHXsdENC6HgqXKtBqISag+1JL9CAy+P8UbO7B3qAdEhLxRtKZHQTWGgsqyiEuV8e+E6
         K97Re4/5DUz4vWTdgV9klnfQQYVyLckZGbyzN8vuCkCMfXpNrOkpRdAJbLhklKATSUE0
         lemA==
X-Gm-Message-State: AB4q+uH61zkH6MLKDlDOoxuEBUI6zVBASvqruN6xkoC0XE1IV8Xte6QO
	SMETM7/L16b3dpRBtSN7MAP+8YMRShvyHVkRsPgNZKg/VoJunX7gpqhVPAA+aNSJ
X-Gm-Gg: AZFdTZf9CvaHaXGDvui1GDzikxXqt8FO2ERMqq3BgUGpw38M+QWpD63n86SXaoMy3m2
	WWbeh2gdy42IwN+i1Hyad1hKBkHWW/VtGzVT1xDX1zs3JICFb1auJq7ro/ZoFcYEhovbbH6XekV
	QX3eihlgTxqCcqpqMgqwuETjPOBe7egwg8dgzSRgAmcGeb7hl7KnB613JKeIk14di+QdsHwl/eq
	Fx7E6db91YzVnWNGIhwSCOwYr6AHImhurL9odHi0B5ilC8KWUz4kFBVhEzVjFa4oG05xuoRDCdQ
	TY7D/x2QU4R60tR10kkc1cb+bB5ekGG5Id4HUsra9olGWuOXgL8Ul63kofrIy8ktLIGrlrzjx+u
	HN7orK0ZTeU7lBmBBB3Aw09r7FcIwoZK6wuF+Lnv6jOCKLHy5VYR67Ig2bWqoP8m9jrVxlhO6Kg
	WKJbEVMR/dUSu9bazcOlJqXHcjVlEkgyW3osPhTPA31lS1g4f9lkGz79xL12ra6y4n7Wog/xhw6
	pMyr9m5alTuaseiJEeylECNZHdTizSA4NRgSz/X1FGoLO9tlHfnhGbgacKoEeACyT1vPRnf28Zt
	X+3rMpHFevmZ7KtpynS0kdR6f7IGJl9cW1qB38irfCMzuiPtdFLoJfOVEzujPycMSqg4AoEJ1zy
	ZaylPzIGMzZeKOs+wxM3+/Q==
X-Received: by 2002:a05:600c:a06:b0:4bc:8888:bf00 with SMTP id 5b1f17b1804b1-4bdcf8b5dc6mr412246145e9.24.1798670426337;
        Wed, 30 Dec 2026 14:40:26 -0800 (PST)
Received: from ?IPV6:2a00:79c0:7a0:a300:79bd:9579:ceff:b73e? ([2a00:79c0:7a0:a300:79bd:9579:ceff:b73e])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae2e934bsm868997095e9.3.2026.12.30.14.40.25
        for <linux-btrfs@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 30 Dec 2026 14:40:26 -0800 (PST)
Message-ID: <a80a6e40-b749-4b7a-bbcf-2a471892f05c@gmail.com>
Date: Wed, 30 Dec 2026 23:40:25 +0100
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
Content-Language: en-US
To: linux-btrfs@vger.kernel.org
From: Andreas Hermann <andrherm@gmail.com>
Subject: [BUG] btrfs-transacti hung in btrfs_btree_wait_writeback_range on
 7.3.11 (RAID1 + autodefrag)
Autocrypt: addr=andrherm@gmail.com; keydata=
 xjMEaoxWNhYJKwYBBAHaRw8BAQdAQ//bczFWYFjstPuLMW3NTYjRxsg1ZXysGclWcGZyFDHN
 JEFuZHJlYXMgSGVybWFubiA8YW5kcmhlcm1AZ21haWwuY29tPsKvBBMWCgBXFiEEB8U7nQOC
 lVHkj4Ab4Vds2pK2HwMFAmqMVmEbFIAAAAAABAAObWFudTIsMi41KzEuMTIsMiwyAhsDBQsJ
 CAcCAiICBhUKCQgLAgQWAgMBAh4HAheAAAoJEOFXbNqSth8DXzwA/0DRU3B3tMxw6+rjXovv
 +/UjYwo3TpA/RRmE3OJMGvjkAPwIHwSbD5D7d3oDBmD/JBl8Qq7+akGSg8eIFQNwRn1LDM44
 BGqMVjYSCisGAQQBl1UBBQEBB0BppLyIR0abJBOGcHZGoCw9If/e49afCxARxapzL1IPBAMB
 CAfClAQYFgoAPBYhBAfFO50DgpVR5I+AG+FXbNqSth8DBQJqjFY2GxSAAAAAAAQADm1hbnUy
 LDIuNSsxLjEyLDIsMgIbDAAKCRDhV2zakrYfA8gmAP90/b6IUiR5NFKbMCnGISMN+JbRanA1
 jTnHJwZ1n/tNNQD/YZLfduMwah2LBE0DrynpDxZi44o9U9mE8cukjfy1SgA=
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

Hello,

I encountered a repeatable system hard lockup caused by `btrfs-transacti`
blocking for >120 seconds inside `btrfs_btree_wait_writeback_range` on
Linux 7.3.11 under heavy I/O. I captured the stack trace via `efi_pstore`
with `hung_task_panic=1`.

### Environment
- Kernel: 7.3.11-gentoo-dist #1 SMP PREEMPT(lazy) (x86_64)
- Hardware: Gigabyte X570 AORUS MASTER (BIOS F39), AMD Ryzen
- Storage stack:
   - 2-device Btrfs RAID1 pool (`AHPC-DPOOL`) backed by LUKS (`dm-crypt`)
     on two SATA HDDs (`ST1000NM0033-9ZM173`)
   - Mount options at time of hang: `compress=zstd:3,autodefrag`
   - Two additional single-device Btrfs filesystems on LUKS NVMe SSDs
     (`compress=zstd:1,discard=async`, one hosting a Btrfs swapfile)

### Workload & Symptoms
- During heavy concurrent I/O (large `rm -rf` followed by an `rsync` backup
   to the HDD RAID1 pool, alongside Gentoo `emerge` builds), the entire 
desktop
   became unresponsive (no TTY switch, no input response) until `khungtaskd`
   triggered a panic at 122 seconds.
- Also observed similar hard lockups after leaving the system idle overnight
   (when `btrfsmaintenance` balance/scrub timers ran).
- SMART and kernel logs show zero underlying SATA/NVMe hardware errors or
   link resets.
- Workaround: Removing `autodefrag` from the HDD RAID1 pool mount options
   (and lowering compression to `compress=zstd:1`) completely resolved the
   hang when re-running the exact same `rsync` workload.

### Kernel Stack Trace (from efi_pstore)
[ 6268.108374] INFO: task btrfs-transacti:1429 blocked in I/O wait for 
more than 122 seconds.
[ 6268.108384]       Not tainted 7.3.11-gentoo-dist #1
[ 6268.108387] "echo 0 > /proc/sys/kernel/hung_task_timeout_secs" 
disables this message.
[ 6268.108390] task:btrfs-transacti state:D stack:0     pid:1429 
tgid:1429  ppid:2      task_flags:0x208040 flags:0x00080000
[ 6268.108396] Call Trace:
[ 6268.108399]  <TASK>
[ 6268.108406]  __schedule+0x5e7/0x1ce0
[ 6268.108417]  ? srso_return_thunk+0x5/0x5f
[ 6268.108421]  ? do_writepages+0xdc/0x200
[ 6268.108429]  ? __pfx_bit_wait_io+0x10/0x10
[ 6268.108433]  schedule+0x6f/0xb0
[ 6268.108437]  io_schedule+0x42/0x60
[ 6268.108441]  bit_wait_io+0x11/0x60
[ 6268.108445]  __wait_on_bit+0x4a/0xe0
[ 6268.108451]  out_of_line_wait_on_bit+0x91/0xb0
[ 6268.108456]  ? __pfx_wake_bit_function+0x10/0x10
[ 6268.108461]  btrfs_btree_wait_writeback_range+0x180/0x210
[ 6268.108474]  __btrfs_wait_marked_extents+0x91/0x140
[ 6268.108481]  btrfs_write_and_wait_transaction+0xa4/0x100
[ 6268.108487]  btrfs_commit_transaction+0x873/0xd70
[ 6268.108493]  transaction_kthread+0x11d/0x1b0
[ 6268.108498]  ? __pfx_transaction_kthread+0x10/0x10
[ 6268.108503]  kthread+0xfd/0x130
[ 6268.108509]  ? __pfx_kthread+0x10/0x10
[ 6268.108512]  ret_from_fork+0xee/0x270
[ 6268.108517]  ? __pfx_kthread+0x10/0x10
[ 6268.108520]  ret_from_fork_asm+0x1a/0x30
[ 6268.108530]  </TASK>
[ 6268.108829] Kernel panic - not syncing: hung_task: blocked tasks
[ 6268.108835] CPU: 11 UID: 0 PID: 174 Comm: khungtaskd Not tainted 
7.3.11-gentoo-dist #1 PREEMPT(lazy)
[ 6268.108839] Hardware name: Gigabyte Technology Co., Ltd. X570 AORUS 
MASTER/X570 AORUS MASTER, BIOS F39 10/28/2025

Please let me know if any additional details (e.g., `btrfs filesystem df` /
`btrfs inspect-internal dump-super`) would be helpful.

Best regards,
Andreas

