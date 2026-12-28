Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798442561;
	b=ekdTr29kQCc59UaZdH1J5G0+uYonevEVss075BnQFuLePgPKv2N2OFBKam+4vywP0YRu
	 ai2kMFLQgETqzuakHdRp8zk2BD13MpM4KeL3PShKF57TMSOXWpDJm6jtrlRBBbiWvDR5n
	 wP37YDL4LZCU7cs1A6xy3+kqkuRmj4I0Tmsrd8DPCdq97k51uWaxNedjW/gULdPGu/VEB
	 qQ0wqGTb4QXrMdX8In224FiNVcKblAMhZn4njHwyeZCvWoDnbw8S4BJScZZ+2Sa9oH8sY
	 EN9h22y3r99yE83YgkUmpgUdCxe9Oj1eYAB9uh49rg8wKnEjbT0MoOc7bR8R4YGYUxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798442561;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Dr5wf9r16ov2f300HHf/g62zExQcJ0QZlMiRtJq8yzc=;
	b=2JfLs9dfMbmSXBm3KJxqxZ4TBAY01snevRwJAdNaF7GHfpa88qoeS5LFoACr+CJRbhiL
	 cazS3maRv5VnWoPgbS+kIU3Su2Dj6aVWTOrQezGUPO9hkc9sQ8PiIK3b7Lv4BV6jxERe+
	 vMSDDyPT1HTWD5NKwJl8i2hi7UymwpYZ1r5FBz/APpoBJQayHNfyCLhxcJg6A0/bLOKys
	 q3zsTQ3MjmSdcAXtfbmuFeoEdcCzSRURFbTtNLmeU8pjpDcAnFFusX1Cnohp7qM6dZDjG
	 3++8bDP1DZGxO+gRIGrwzKlROyjOHiBpmpPgZiuagbWsAeBlz6ynHY+6beQBEg0rzPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=W8J0derp;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 115E3606A31F
	for <linux-btrfs@vger.kernel.org>; Mon, 28 Dec 2026 07:22:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 115E3606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=W8J0derp
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bdc22dc8efso48896795e9.1
        for <linux-btrfs@vger.kernel.org>; Sun, 27 Dec 2026 23:22:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798442559; x=1799047359; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Dr5wf9r16ov2f300HHf/g62zExQcJ0QZlMiRtJq8yzc=;
        b=W8J0derpuips/Z8pHDztqtPwd7ySG3IqYJoZh6IvarfzxMw9KElCGpq2iAbu7O7PdA
         f0bRQ61NfjXXfwTLfY18v+tTEmJBnHg4gPF1aK9PYjo30CRK7oa5/2pzzqc0eTNNW6lC
         zJjAYpUWP58FusUZHsa3JKH3tCaUyr0S9jFA7CEEiXatUnBWXwl9N1SpqX+ntt5RzDOR
         HvE1ggQL+dbu4oC9mRX16vLgoWsS0xu8bFR8nfObBqB3Gzl7n8gZ4nF8gSJKw3mWb33x
         iEoP0WUJ+ZVLNrfUattwkbvcLaC2HVDR6y+yA5BNWNAzC8oVTSwPlGPaWA5Cfi0Pto43
         LKhQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798442559; x=1799047359;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Dr5wf9r16ov2f300HHf/g62zExQcJ0QZlMiRtJq8yzc=;
        b=afPvWbbqysEbMZh7NeUCQq3heeWDfV+cMi/NLcfSB8dJzmPOj/RpPqvAxn/n80GsTe
         7+iSHHFENmBuclNnDKbVXZTsgqLWoRQEZXcZ3enwNiRznfniglw8Ao5xJo7zF/5sDl44
         UHn6jElZ9ofjo9Dtcireut9A2yXKLCJ/gPZHM1WUqFOi2FctB5Tz2sbHbwF4NPW1H2KV
         C/RiWh+NRfYYPdUAV/qbbKQPtwEDAjb5fHwDUygYvL65ie3cVs4o+OnQ6vxePi0OXW2y
         au7T1+vJqTlO7UHVMiWFPHjTV3HkYgkGfVY5+7pw23zIAdoA/6dqmpBiXGS0D2tZcy/E
         Buyg==
X-Gm-Message-State: AB4q+uG3blhOdhn8cQP5rW5B46zA8u2PYcKDTmVCwUBzj7O4mR0DF5w9
	VSikX9aJwZSu6ewyWSM+Eyx43hcb6HMVo+xJbHw1b2hwwoG2u4NKJyHK4t8pZO09
X-Gm-Gg: AZFdTZcxl+Puo/Vf15eCLw7kfPxAmxWHlnyHtDGr0lNnuKTNEOEZ0pLq5M1j9KDW1HI
	8Yd+RC+AviZkrrFAXrBweRi5y2nQa6fQMYVWgoYrwf4w/+CpsZ713lJ8cuXlwMHCbcVSEhaSS/8
	UH8dwShQsFHO0b0Afg92D43khNV0PEbSrPl5uidGfADEA5L0O3iwShcQ2LxhZWeZKwEo9xEzkgx
	sp8RxZJjnBrapwksH+pXwppsggk5bChM77VhEzFCa41e7Rmjz5f/L0J0oqkgosGr1WcAShtm1Jr
	dcg2ljY/ru4JFnK9lcydGfbJFjxThsLvBdt7AY4cRB3x5aSJMVNKqwrnFBXTyNHYQKIA8/9XMmu
	NOfvnzYBpEj8VJSGPRTVldUH6pDwgJyKuPGwKSgb+eF66uP2XVWQ3AeidNi3cCqS9O2CmvK310d
	HHf6bkGM08H/myDFWcGcluybsPkSA+cn9TZqQXtL3odfnHqy2ESNlHYwAC817kUj+UBloLz9HEn
	gGx4/9WMur1zBZ6bI9AWq/oI7EQSmKAw+tB9jnkYMUzoMSnWp30m/L+xNnp9JOr2lWSm4oOT9uP
	2u6Wb7e5FY++0TyAKbDIir7e8hdAUP0kUHffbxUDhi9FoQgigVMl25BdEpzi1D/munBTRbR45Cn
	V9rkCCKr+fCAEnklhmr5gz3K+ym1GpPkd9dGvVNdX
X-Received: by 2002:a05:600c:1f95:b0:4bd:c97c:c886 with SMTP id 5b1f17b1804b1-4bdcf8dba74mr313842635e9.27.1798442559166;
        Sun, 27 Dec 2026 23:22:39 -0800 (PST)
Received: from Arbeitszimmer ([2001:9e8:db11:d00:9815:1039:7b73:d700])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda3a8ccb2sm481781165e9.1.2026.12.27.23.22.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 23:22:38 -0800 (PST)
From: Christoph Berliner <caberliner@gmail.com>
To: Miroslav Cimerman <mc@raidlab.org>
Cc: linux-btrfs@vger.kernel.org,
	Zhang Boyang <zhangboyang.id@gmail.com>,
	David Sterba <dsterba@suse.com>
Subject: Re: [PATCH] btrfs: fix lost fsync data after a failed superblock write
Date: Mon, 28 Dec 2026 08:22:37 +0100
Message-ID: <20261228072237.31241-1-caberliner@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261227024106.2931963-1-mc@raidlab.org>
References: <20261227024106.2931963-1-mc@raidlab.org>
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

Hi Miroslav,

I tested your patch in a VM, maybe the results help for v2.

It works for failed writes. I used raid1, raid1c3, and raid5 with raid1c3
metadata. The number is how often the old content was back after an fsync
and a power failure:

                                       before     after
  Writes to device 1 fail              24 of 24   0 of 24
  Writes only to other devices fail    0 of 24    0 of 24
  No write errors, and other controls  0 of 27    0 of 27

A kernel with KASAN and lockdep gave the same results, without warnings. Your
script prints "old" before and "new" after, 3 of 3 runs each. I also ran 187
fstests with your patch: 167 passed, 19 were skipped, and btrfs/292 gave no
result, as my test devices were too small.

I can also reproduce the two cases which are not covered yet. fsync returns
0, but the old content is back after the next mount:

                                       before     after
  Device 1 missing, degraded mount     9 of 9     9 of 9
  Device 1 disappears while mounted    9 of 9     9 of 9

Device 1 is back for the next mount in both cases. The superblocks of all
devices then have the same generation, but only the devices which were there
have a log_root. For example with a degraded mount:

  device 1:  generation 10  log_root 0
  device 2:  generation 10  log_root 30523392

The script below is based on yours and shows both cases. It prints "old"
twice, with and without the patch.

The cost while the superblock writes of one device keep failing: with 4
writers, an fsync took 1.7-1.9 ms instead of 1.2-1.3 ms, and 2 to 3 times as
much was written. Without errors I saw no difference. This was with small
devices in memory.

I can run the same tests with your v2, just Cc me.

#!/bin/bash
# Both prints must be "new". Uses /mnt.
modprobe null_blk nr_devices=0
cd /sys/kernel/config/nullb
for d in n0 n1; do
	mkdir $d; echo 1 > $d/memory_backed; echo 512 > $d/size
done

for t in missing disappears; do
	echo 1 > n0/power; echo 1 > n1/power
	mkfs.btrfs -q -f -d raid1 -m raid1 /dev/n0 /dev/n1
	mount -o device=/dev/n1 /dev/n0 /mnt
	echo old > /mnt/foo; sync

	if [ $t = missing ]; then
		umount /mnt
		btrfs device scan --forget
		echo 0 > n0/power
		mount -o degraded /dev/n1 /mnt
	else
		echo 0 > n0/power
	fi

	echo new > /mnt/foo
	sync /mnt/foo && echo "$t: fsync succeeded"

	# power failure, then both devices are back
	echo 0 > n1/power
	umount /mnt
	btrfs device scan --forget
	echo 1 > n0/power; echo 1 > n1/power
	mount -o device=/dev/n1 /dev/n0 /mnt
	echo "$t: $(cat /mnt/foo)"
	umount /mnt
	btrfs device scan --forget
	echo 0 > n0/power; echo 0 > n1/power
done

Thanks,
Christoph
