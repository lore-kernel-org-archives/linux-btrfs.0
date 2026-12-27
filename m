Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798406965;
	b=20vqTiG87g9hPAeShG/rln6tDR+mQZLmmcZfqc59LKN0vppiAcSvogJkaF9Fzl9uuF3G
	 uzoIHYcAY1TluORdero/k4w+0heFkRc67goYAV1VY1ogLIvxm/l45ER2pEgfulQHa0Snb
	 F/YRC8WmEQo4kCeaq2bBaiaJWI64AMCgDkDavw9l1qTHxmqWwwC9mJ7a82+TITtfFCKC2
	 RKdSZaMlnb+uF84mMmVvMFBF9vKjLyLrds1wYyhqyLRxzMmwU7IksOGdiA3Se/Xf7yKkj
	 jbuXD7Vr21uMTDcEq8TxqGaritd3PEZcW074okQrFRC8xGbpHYqS8lS9ykNjshPAkow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798406965;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=hmH4oC0A2NhwtnpR8eS2egLBgDp3SouB3AASvgwcohU=;
	b=rlWZOLm6xzRBpVkcOFC5NFU2jVwcMWQsYEkqSJlJbKT7M56lwr4HHWL6+pXST/h2CH/m
	 UWasmA1Dcskd3a+PchO+WaJ5pTPNZuUjUWI6AV8jHWKTlZWcsSpg6dcJur8RZSLs/9PwK
	 VYqVFDD6DPjGsTFMKC/dLzBfq8B/ec+CWJETlioTPZxsAZzDEHlYY2eWJm+ddJ7A3fhOw
	 tKzMwfhj/rakVEniHL5IGEGsQpx7Pj36JCCyQYUPzFmS++SyTcn9PODiv6H51nCUyIZuS
	 5uXamPXKZgX6WFEHhvnpfj+w48JmSUrKEjZ80h2+icqQFy9B7XRA/SMrCMxbX9zkHnQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bOx81SV0;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1CF9606A31F
	for <linux-btrfs@vger.kernel.org>; Sun, 27 Dec 2026 21:29:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E1CF9606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bOx81SV0
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-4efb90d8790so2994383f8f.0
        for <linux-btrfs@vger.kernel.org>; Sun, 27 Dec 2026 13:29:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798406963; x=1799011763; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hmH4oC0A2NhwtnpR8eS2egLBgDp3SouB3AASvgwcohU=;
        b=bOx81SV0oyG5vOIw/ptNFfZTXndvzz0H3uopHHfr90jYHbE8L9MM/vuiaUaj1rfldp
         8UMwsZrKugluOUqKdxZjpLMVabmXrXZE9LjjzJf5iVy6QlaM7KaSNujiDznfZPfT1inS
         tAZqMUPRxZcXaT1FUZlqAxnP2G0hKFwxnUPnlCriBXAB47ks/UQn4QhFIlmlATAJRZG4
         3dq3nhHwT7GU9WfbWtR4PHHrmj5mEEiHRE1HO+odprGAM0VPT72fWUL7tV1gRgXv1OZY
         fpxk5Aqai+Yvg6vigLGFKUab89Qi0+yHINaF9V8gLTaHoepRWC+np3BVS3nvu/045aSa
         2DNQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798406963; x=1799011763;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=hmH4oC0A2NhwtnpR8eS2egLBgDp3SouB3AASvgwcohU=;
        b=p/TSYLgWCntrArFlvawdjOBNe7dfflr4T7ko/aMqA5CfqXpoTJKkz0/r8QyO0Z60jQ
         ubqFTBF2H0hKPkP9LLHoxa6mfaiMsqr1n2i3D/EVbAQDvYnL2ahw7N8b/DAAQENhKnWR
         gFTNNJa/l7UHfJ03fqsh0NbMvbEoF8yiafsr5nHFiUyHJpDntNlQByY6dCIZWnL7MD9Q
         pMznIuo9AuWwmG1zmKj6C/+kgywD34yywGwJLfn1Up4jLzNEEK6OnkhvGQIncjOtomp8
         dBsWJq7oaJIPrrLDzYXRf84lM9ejVx/Wib7l7HH2rPNAEeGy6yIXG15v+xvH+054X4BX
         /R1A==
X-Gm-Message-State: AB4q+uF5s/MSoHJ8TAox7ADzJrIEtNbPPGJRudz6hytZDIO/ANT6qqLP
	UEGVVgbQGCwUNE4K+FY3TGWi+DeZwfMNSoat05GDD05ZhSaWZzZKmlIfINLGxw==
X-Gm-Gg: AZFdTZfjcKFBba4MZavP5qKG94GV0kM89mrX7CJLB2VWSEn7ir4dfRsPJUNbd9HMubo
	rK4n5sPD0wsilVbEYO82OnI95Q2b2cSXIvqakfmOCP0TcXn2zv0V2yZKNUs80JIgLxIT5dpXojN
	wjTL2bRaEDW0DhtgYp503rj7mwDQbJPZMxSynEKifoSQ9REE5sg3P6UQJhn5vDvANVVLecU3GpF
	eTwk5eRmUIqpmJOVJjy5cnJznkjVYqYkSBrFsE+8LhQcktGNHb6r9lW+FHeEuKz8jAHe2/oDtwP
	GdSZ3kg0tiLjGfQIRYYcyJ1JS2iubTRCDwLC53zw8Tk8FaFrTgaX2jwS8nDzV+nv7j2NWpxkRNP
	HD2jG9tX0P1tT3TOt6oKbHYGikJris56GllbfcUj5WfQA7WAvAZKvXeaULCJH6Psu6hHyvf4rC3
	XCKoNQd8iiaTlb+m7wGPKlQiStOadPpX71wDeb3dEM1SSI6zui68WDM2c0u83wZ1QSZacf/wIMN
	ejnLCIXuh/3guzs1r63TQw596ATTkezzIufpkNCO3BXqafYEXkbA5cd3fJFaEe+zFNuukpbXYGk
	ybFIiOdX02yjFueQBoElyyHGi9xgb4FgiHyPv/so+hZ7xt/whr56BCV8KzblZdWeQGd2fGg3b9T
	j5E1B6zC7YyeRg4IoId7LQ8f+JwjjYpIZ+pp+ySfYvw==
X-Received: by 2002:a5d:62d0:0:b0:4ec:5562:2022 with SMTP id ffacd0b85a97d-4f00e1e2ccdmr23452863f8f.52.1798406963036;
        Sun, 27 Dec 2026 13:29:23 -0800 (PST)
Received: from Arbeitszimmer ([2001:9e8:db03:7f00:7b7f:4296:1316:98c7])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f13ea99db3sm32026659f8f.45.2026.12.27.13.29.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 13:29:22 -0800 (PST)
From: Christoph Berliner <caberliner@gmail.com>
To: Qu Wenruo <wqu@suse.com>
Cc: linux-btrfs@vger.kernel.org
Subject: Re: [PATCH] btrfs: scrub: do not use a wrong rebuild for readable sectors
Date: Sun, 27 Dec 2026 22:29:21 +0100
Message-ID: <20261227212921.1898695-1-caberliner@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <c27380c0-4aa8-411c-a102-d29de01dffbd@suse.com>
References: <c27380c0-4aa8-411c-a102-d29de01dffbd@suse.com>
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

Hi Qu,

you are right, your case is fine. The problem is when the device with the
parity is replaced. Sorry, that was not clear.

With your numbers, and one unreadable sector in vertical 0 of data stripe 1:

                   Vertical 0         Vertical 1
 Data stripe 0     0xff (csum)        0xff (csum)
 Data stripe 1     unreadable (csum)  0xaa (free)
 Parity            0x55               0x66 (should be 0x55)  << Replace source

To calculate the new parity, scrub reads both data stripes. The 64K read of
data stripe 1 fails because of vertical 0, so vertical 1 is marked as failed
too. It has no csum, so this error is never cleared, even if a later read
works. All mirrors are tried, and the last one is used, which is a rebuild:

 0xff ^ 0x66 = 0x99

The new parity is then

 0xff ^ 0x99 = 0x66

So the replace writes the wrong parity again, and reports success. But data
stripe 1 still has 0xaa on disk. If the device of data stripe 0 fails later:

 0xaa ^ 0x66 = 0xcc, csum error

Without the unreadable sector, replace writes the correct 0x55. With the
patch it does so here too.

This simpler script does exactly that, and prints the bytes of vertical 1:

  before: data 0 ff data 1 aa parity 66
  after:  data 0 ff data 1 aa parity 66
  cat: /mnt/file: Input/output error

With the patch:

  before: data 0 ff data 1 aa parity 66
  after:  data 0 ff data 1 aa parity 55
  good

#!/bin/bash
# $1-$3: RAID5, $4: replace target, all blank, 4K blocks
# where <logical> <mirror>: print "<physical> <device>"
where() { btrfs-map-logical -l $1 $dev1 | awk -v m=$2 '$2 == m { print $6, $8; exit }'; }
# byte <device> <offset>: print one byte
byte() { od -An -tx1 -N1 -j$2 $1; }

dev1=$1
mkfs.btrfs -q -f -d raid5 -m raid1 $1 $2 $3
mount $1 /mnt
xfs_io -f -c "pwrite -q -S 0xff 0 64k" -c fsync /mnt/file    # data stripe 0
xfs_io -f -c "pwrite -q -S 0xaa 0 4k" -c fsync /mnt/small    # data stripe 1, vertical 0
xfs_io -f -c "pwrite -q -S 0xaa 0 60k" -c fsync /mnt/free    # data stripe 1, the rest
start=$(filefrag -v /mnt/file | awk '$1 == "0:" { print $4 * 4096 }')
rm /mnt/free
umount /mnt

read p0 d0 <<< "$(where $start 1)"
read p1 d1 <<< "$(where $((start + 65536)) 1)"
read pp dp <<< "$(where $start 2)"

# Vertical 1: wrong parity, 0x66 and not 0x55
xfs_io -c "pwrite -q -S 0x66 $((pp + 4096)) 4k" -c fsync $dp
echo "before: data 0$(byte $d0 $((p0 + 4096))) data 1$(byte $d1 $((p1 + 4096))) parity$(byte $dp $((pp + 4096)))"

# Vertical 0: data stripe 1 cannot be read
dmsetup create dust --table "0 $(blockdev --getsz $d1) dust $d1 0 4096"
dmsetup message dust 0 addbadblock $((p1 / 4096))
dmsetup message dust 0 enable
udevadm settle
btrfs device scan --forget

# Replace the device with the parity
mount -o device=/dev/mapper/dust,device=$dp $d0 /mnt
btrfs replace start -B -f $dp $4 /mnt
umount /mnt
dmsetup remove dust
echo "after:  data 0$(byte $d0 $((p0 + 4096))) data 1$(byte $d1 $((p1 + 4096))) parity$(byte $4 $((pp + 4096)))"

# Lose data stripe 0
wipefs -q -a $d0
btrfs device scan --forget
mount -o ro,degraded,device=$4 $d1 /mnt
cat /mnt/file > /dev/null && echo good
umount /mnt

Thanks,
Christoph
