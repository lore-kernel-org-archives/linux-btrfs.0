Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797480354;
	b=ePGPGgJmrKrJQir++sY5J7Wlb6CVAyqX+WTD0yy71Ajy2ZyzR4v+igIJHkZkdDo7xbTb
	 c63D940/qdMDF4iMc3CXc4z8y+z00YlodNyb5nC0jbHXPjGth6+7USUzuGqfWeytUgFUq
	 MMI0ldmd5vpdMWVryq+V1YvciUxHeDRnGN7pMa/DiMmUcTm0fpI5uZa2PObezv9OSV++a
	 ryDv8U3KSMJKRv86KDSPOxfoT+RLh2eku7egB+2y9twzxOJKsewbqk5rEPwLavkB8Cxwc
	 IEYLo0rxDTa5latR2nHpTzSDYvHcifpE0wrm0NQpNc/+cIu4PPQ99bOc0+6wCmHs7+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797480354;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:References:
	 Content-Language:From:Autocrypt:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=EZVTkeOQHesDNOnPdDYA4p5hJtaAItLWDmp/wRU/EH4=;
	b=F81zwj7I77wa8kJAeIIK6TM3RZ+Nq98uQIY4W1nHbmCYOueMcgXxdBfTaVapXkSlOTAA
	 rS0TxI6s3GZK3hzaR+TEUqOf69fW4qPglaz0mN5mKTLyInjwYUmrcQApaiJen41pUxdBk
	 r400liQ/NmYbwHmLWQ0HwUYKJNpzzLaOx7syxlayjekws9XGR8YdxPlS2n/eQIMXEqmxs
	 zuF1OaNBHczowBEJ7TiUbBJtyWEP4xL0APhCT7HhWXT5X+m/7zHG+IMyFOotTRfzQjItG
	 N2ECg7yab5nZ+tGGmfY53ERmnRebKSRkexPMWbbOAnGqnP4aNFTyZP48shh9wbVmJ4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=Ka1eOeRZ;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1EFE606A31D
	for <linux-btrfs@vger.kernel.org>; Thu, 17 Dec 2026 04:05:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D1EFE606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=Ka1eOeRZ
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-48e09aa5264so133825f8f.2
        for <linux-btrfs@vger.kernel.org>; Wed, 16 Dec 2026 20:05:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1797480352; x=1798085152; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=EZVTkeOQHesDNOnPdDYA4p5hJtaAItLWDmp/wRU/EH4=;
        b=Ka1eOeRZymY8WsKGZqpL87KqM/ADng8pA1lVWd7ydQCUDJ9xJioCP5jhtqquRib78w
         WJY0lQ0MO5c3P3xdnNmgIVVJYtud7p53LD72QPf0O3ist4/c1oifxQmzH0rLeHXo9fLd
         0qYlOYQzYuaRiZCaFeOxRHnjWAtEdUaH+qvNqlaLh0BBOyI+Jks/H7he3CVhzZ0qDJvs
         joWFOc/V4AY9u8mT1Y9DshX+mPUva8HDYd/efYAbGcCSr10VXqtCOv9B9xAC8Qceod5t
         pRZguUDFP+fgYtuDYJCdJskHMvqOmzDpHutZ4ESSyjsoFHf+EzVVAhrNm/O/D2U/Jnmu
         Pqjw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797480352; x=1798085152;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EZVTkeOQHesDNOnPdDYA4p5hJtaAItLWDmp/wRU/EH4=;
        b=EbXl/8LzeYybxgwmWFc0MEgyjPZ7kWqPvAaQpdjITCQvwETM6giYidsCzI/bdJ9xgI
         ki+B/ZKXd2JEKU+zUmevUpshDFn3wTniL7DoXCHOTq9PteUDoLCm6roCbuZFJShDRTgt
         wjD345dE1Dm17kPCRqkpXulxi0SeEEEO58iVZbD/pWlnhMCZ+D/ECNr8V/8X2SAWP5Uu
         /3Mcv4HinkYG0dQe5QZ74uaFs1Bl7ZsxrH81ygA9OfiWxG5Pkkcytv4AaxTRnFyGrkfX
         xg6pY03jL09tsWY7svmXF+7CcapDo0QSh8lB2mU0Id+gWi/S3KJw1lxfeIEpR07K+k0Z
         3UYQ==
X-Forwarded-Encrypted: i=1; AL+hErHFUnc1VmjoGBtSMX3C0ov4CdaOOQv1brRemKUI9GfcAimtYvm1X8hJwuTLCn+YEJl9YzEDiG07K9MkJQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uEXZ0Shqia7UxFti7l5pn5nm8AILsNtGiW3ZIPFb6rGpeoC/m0U
	1WgtPxoezdCw+NGIokSkiZMoCYo8XZOgLNzALB4KI5gSSxYJEu3AFRUHqXYNLcTHyJY=
X-Gm-Gg: AZFdTZeLEjsEsppRJ09Vt/6r1nD7usotKAdCWTuEcPDFqG987Zv/52zyIUZzJh74xDb
	fxn3ICxGSX4ncZQIB2Hm0r8TjLdAJgDX52h5MtPwLJYWTc1R8kmxkL8TrF5snF+ysdPRnfuWWwr
	/SCuEoyaUmxVjd0KuyeK1bQaQ/wcclNbnE4wvgUf/IupnQ+AyXPHp/a1Jsjd1rN7sLQTRNZGUUs
	O29NDQPZZev8ZdXJE4sXxQXExyRU999Cff6Zhz9ad+/tMmhU/izeTRxPxXxo+RjaF1JztK5zYU0
	VUG0Vs6OHw0TB55ZtB2m1sR/kJH3QWDjfhjf7H3F3KJJUsNubJ+p35bbyrvf3M9v9oZ/I/8piuW
	hkg20DhOGg7DVqV7UjfV1OvU01eBvcXyWFIKXuMVN5gL0w2Ea9WoyHmlxN96i6v7fPgQhDHhN9L
	v0YfHOgGuCEg5RSbDTCTVCL356TXikJ8GngwJlSWXRFsW53ZLi+lb8CKbPTpX5rw+flDi2jZ+g8
	XBdFGYoSoG4K5rZoCVkbkpXsujJAEz8RDhiv7MpiLIFvWV37QmiBlrScZOJtvQmNKXvIlf4+OeO
	flw4L6OouWzBucwx9DbQAwbyU1hsEfMuqSPN1a/Vtj4=
X-Received: by 2002:a05:600c:3e19:b0:4bd:813f:5585 with SMTP id 5b1f17b1804b1-4bd9e0b0e20mr8051025e9.6.1797480352040;
        Wed, 16 Dec 2026 20:05:52 -0800 (PST)
Received: from [172.16.0.229] ([159.196.52.54])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b96ac2119fsm1277074a91.7.2026.12.16.20.05.49
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 20:05:51 -0800 (PST)
Message-ID: <3d33b620-aa8c-4b9d-bc69-f7fe2b6e3b0d@suse.com>
Date: Thu, 17 Dec 2026 14:35:47 +1030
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
Subject: Re: [BUG] btrfs: false checksum errors when O_DIRECT reads share a
 buffer
To: Flaviu Tamas <me@flaviutamas.com>, linux-btrfs@vger.kernel.org
References: <CAKCn7JH3Y58T5ZdqVR9k1qAPhJLqkRnxaTnYrU0zF_FMU7kijg@mail.gmail.com>
Content-Language: en-US
From: Qu Wenruo <wqu@suse.com>
Autocrypt: addr=wqu@suse.com; keydata=
 xsBNBFnVga8BCACyhFP3ExcTIuB73jDIBA/vSoYcTyysFQzPvez64TUSCv1SgXEByR7fju3o
 8RfaWuHCnkkea5luuTZMqfgTXrun2dqNVYDNOV6RIVrc4YuG20yhC1epnV55fJCThqij0MRL
 1NxPKXIlEdHvN0Kov3CtWA+R1iNN0RCeVun7rmOrrjBK573aWC5sgP7YsBOLK79H3tmUtz6b
 9Imuj0ZyEsa76Xg9PX9Hn2myKj1hfWGS+5og9Va4hrwQC8ipjXik6NKR5GDV+hOZkktU81G5
 gkQtGB9jOAYRs86QG/b7PtIlbd3+pppT0gaS+wvwMs8cuNG+Pu6KO1oC4jgdseFLu7NpABEB
 AAHNGFF1IFdlbnJ1byA8d3F1QHN1c2UuY29tPsLAlAQTAQgAPgIbAwULCQgHAgYVCAkKCwIE
 FgIDAQIeAQIXgBYhBC3fcuWlpVuonapC4cI9kfOhJf6oBQJq3ujyBQkUpLw5AAoJEMI9kfOh
 Jf6o8OIH/0mqW+TQM4m2x3hCsnK+oB4yJH1qnGvIhFF/Lhs48wI02sGh6/4aA0hkCDfd9LHQ
 +ci4FUepZ9y4VS01+oIExbg/8ytzGYTzLtb44jK2GBOBVSJkMiha6jp22XFt7WUkT/tvbreu
 WWdGsaJIRQaZChy7xsMI8lqQ2WdmluZJ4LT0wD3l/l6QU1ZseMGySebdY9sVOQEOJNV7Qj92
 /KOAFNmeZshV/qDI8Iw1RTs6TvLqCcqmlZLCmJkYSVhT1RonWRren8xIRcFEgMe004IDnt7V
 qdQhk/nhTS9x9MBAhMRl0TTE1VKDLvVALsud3iZLrmmtYvwPApzGJk052f0m28vOwE0EWdWB
 rwEIAKpT62HgSzL9zwGe+WIUCMB+nOEjXAfvoUPUwk+YCEDcOdfkkM5FyBoJs8TCEuPXGXBO
 Cl5P5B8OYYnkHkGWutAVlUTV8KESOIm/KJIA7jJA+Ss9VhMjtePfgWexw+P8itFRSRrrwyUf
 E+0WcAevblUi45LjWWZgpg3A80tHP0iToOZ5MbdYk7YFBE29cDSleskfV80ZKxFv6koQocq0
 vXzTfHvXNDELAuH7Ms/WJcdUzmPyBf3Oq6mKBBH8J6XZc9LjjNZwNbyvsHSrV5bgmu/THX2n
 g/3be+iqf6OggCiy3I1NSMJ5KtR0q2H2Nx2Vqb1fYPOID8McMV9Ll6rh8S8AEQEAAcLAfAQY
 AQgAJgIbDBYhBC3fcuWlpVuonapC4cI9kfOhJf6oBQJq3ukKBQkUzDspAAoJEMI9kfOhJf6o
 SNsH/1ysUWOKmzY0rGS3ZdS61QgqMGhSWD/EJ4UiPw+xO4l4+GtX0fOAqxqsmBKqje3vyhBa
 Z5o/1Y+gNiN+E6RBcSz4b1TAd78sQ2bvT5DWOvBjeeVxHdiuQMIn4S8xk5ZpySBw5ifjoiuL
 0M33UVtJOzM8yfAeL+d/Rp4leJw72SutjkLyZTG/gJIp4pJGD/kFHn24OLL0IxEcO0gOekNZ
 os5e1R6jAJ2ILk7+MDnvU8wXHcCiVzuDhJLI1tih1uUIE50muHQJWbYuVBbdJeu8WlIDDssx
 UOCxLylNG3gDXV5MhLubPTOpp9OiFc/XC37nvkgEcrlmlOFBv4/NJCbECpo=
In-Reply-To: <CAKCn7JH3Y58T5ZdqVR9k1qAPhJLqkRnxaTnYrU0zF_FMU7kijg@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit



在 2026/12/17 12:10, Flaviu Tamas 写道:
> Hello, I've come across a bug in btrfs while running a Windows qemu virtual
> machine on a qemu disk configured as cache=none. These showed up as IO errors
> to the guests, and as errors in the system logs. A brief snippet:

It's already reported by other people.

And the fix is already in the for-next branch.

> 
>      BTRFS error (device dm-0): bdev /dev/mapper/cryptroot errs: wr 0,
> rd 0, flush 0, corrupt 249, gen 0
>      BTRFS error (device dm-0): bdev /dev/mapper/cryptroot errs: wr 0,
> rd 0, flush 0, corrupt 248, gen 0
>      BTRFS warning (device dm-0): direct IO failed ino 37279132 op
> 0x8800 offset 0x1464cf000 len 4096 err no 10
>      BTRFS warning (device dm-0): direct IO failed ino 37279132 op
> 0x8800 offset 0x1464b0000 len 4096 err no 10
>      BTRFS warning (device dm-0): direct IO failed ino 37279132 op
> 0x8800 offset 0x1464cf000 len 4096 err no 10
>      BTRFS warning (device dm-0): direct IO failed ino 37279132 op
> 0x8800 offset 0x1464b0000 len 4096 err no 10
>      btrfs_print_data_csum_error: 2 callbacks suppressed
>      BTRFS warning (device dm-0): csum failed root 258 ino 37279132 off
> 5474414592 csum 0x8bc96c50 expected csum 0x9af5e1b1 mirror 1
>      btrfs_dev_stat_inc_and_print: 2 callbacks suppressed
>      BTRFS error (device dm-0): bdev /dev/mapper/cryptroot errs: wr 0,
> rd 0, flush 0, corrupt 252, gen 0
> 
> Unfortunately, I am not very familiar with the Linux kernel code, so I've
> relied on an AI tool to identify a root cause and create a minimal reproducer,
> which follows. I also have a patch which I can provide if requested, but I do
> not understand it well enough to submit.
> 
> ---
> 
> 
> I reproduced this without QEMU on v7.4-rc7 (b484b0d628dd) and also saw
> it on 6.18.67. The program below runs two threads. One reads even
> blocks and the other reads odd blocks. Both use O_DIRECT and pass the
> same 4 KiB buffer to pread().
> 
>    truncate -s 1G img
>    mkfs.btrfs -q img
>    mount -o loop img /mnt
>    cc -O2 -pthread -o repro repro.c
>    ./repro /mnt/file
> 
> On a fresh filesystem, one of the reads failed:
> 
>    pread at 8192: Input/output error
> 
>    BTRFS warning (device loop0): csum failed root 5 ino 257 off 8192
> csum 0xf43dfbfd expected csum 0xdca6ddaf mirror 1
> 
> Between device completion and checksum verification, another read can
> overwrite the user buffer. Btrfs then computes the checksum of the
> second block and compares it with the stored checksum of the first.
> Reading the failed block again succeeds.
> 
> The application can't rely on the contents of a shared buffer, but the
> race shouldn't cause EIO or increment the device's corruption counter.
> 
> With mkfs.btrfs -d dup, I still got EIO. In one run, Btrfs also rewrote
> a good copy five times. It used the same user buffer for the repair,
> so another read could change the data written back to disk.
> 
> --- repro.c ---
> #define _GNU_SOURCE
> #include <errno.h>
> #include <fcntl.h>
> #include <pthread.h>
> #include <stdio.h>
> #include <stdlib.h>
> #include <string.h>
> #include <unistd.h>
> 
> #define BLOCK 4096
> #define BLOCKS 16384 // 64 MiB
> #define ROUNDS 100000
> 
> static int fd;
> static void *page;
> 
> static void *reader(void *arg)
> {
>      long first = (long)arg;
> 
>      for (long i = 0; i < ROUNDS; i++) {
>          off_t off = (first + 2 * i) % BLOCKS * BLOCK;
>          if (pread(fd, page, BLOCK, off) < 0) {
>              printf("pread at %lld: %s\n", (long long)off, strerror(errno));
>              return (void *)1;
>          }
>      }
>      return NULL;
> }
> 
> int main(int argc, char **argv)
> {
>      if (argc != 2) {
>          fprintf(stderr, "usage: %s FILE\n", argv[0]);
>          return 2;
>      }
> 
>      // Incompressible data, so the extents are not compressed (which
>      // would turn direct reads into buffered ones).
>      int out = open(argv[1], O_WRONLY | O_CREAT | O_TRUNC, 0600);
>      char *data = malloc(BLOCK);
>      srandom(1);
>      for (int b = 0; b < BLOCKS; b++) {
>          for (int i = 0; i < BLOCK; i++)
>              data[i] = random();
>          if (write(out, data, BLOCK) != BLOCK)
>              return perror("write"), 1;
>      }
>      fsync(out);
>      close(out);
> 
>      fd = open(argv[1], O_RDONLY | O_DIRECT);
>      if (fd < 0 || posix_memalign(&page, BLOCK, BLOCK))
>          return perror("open"), 1;
> 
>      pthread_t t[2];
>      void *failed[2];
>      for (long n = 0; n < 2; n++)
>          pthread_create(&t[n], NULL, reader, (void *)n);
>      for (int n = 0; n < 2; n++)
>          pthread_join(t[n], &failed[n]);
> 
>      if (failed[0] || failed[1])
>          return 1;
>      puts("no errors");
>      return 0;
> }

