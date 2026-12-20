Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797781089;
	b=FsJVD7UPQGT8gkQiRB7atyv5kkXeb4VaC0D5RNs6cgL48xJ7/mOh2+y4JtN1Kn3+DCA8
	 IJlcwSw5ugsuJtmZuCCwY8KeHCIVR4KQMLMUHOy4lHVEmPGWH8848O1idyUpDIs3OVBeF
	 htYJyJfXC0gzOt+o2vE69te8Xs4q2bZgduVKLK5uysegbkogFOFGwzzZXejKUwUEYsw08
	 +B8YEjJEwVq7Z/7u5MRQNFtZDWUiVTEcqmkNeQeoKF/BDkQ/qpon9rjxGS5m0IScFWW/L
	 1iyQfKcJjEq6PujhlYJ0wkMRuNWyr+85NYxJnKYJGRyXDfkG8w3gB3+FU9pHvPEpzqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797781089;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=2l4pg6bzn+M7fElYX5RryHnJ1fDWRLAallozrhqw+BI=;
	b=eCsX4A6vA6Nw0r7YNO8dPe8hXddCrJp5DQHOkDCfazH0RFt6vPlT0cDUbXS3TFmP84Lt
	 GGp1FKhunMNEvYiuvpqp3x88WB5JfYeK1tBgrQS+mpc7Nxb/tNAEV3UqGUoM1Q5fo8EqP
	 s6hFgWCgzUNiY46B92y/GwbX1ZBM61xlwsxey0SzOFPCswm0N6KMgi2m7BCr1DALhs3bf
	 5w0JwFRStKW2/4sEGa2EydA1QAH+Z0gldyRJHw7nASwrKE+M0LlXk33lbyhhRmFiRav5D
	 +FDBRcokWO0AXL+3mmDMSdqx5jRrQPFDavHg7AGQRglKVqE00Dt0H5Gybcpbd7vHeXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZT7x57Wo;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24A2C606A31A
	for <linux-btrfs@vger.kernel.org>; Sun, 20 Dec 2026 15:38:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 24A2C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZT7x57Wo
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bd882d75dcso18145085e9.0
        for <linux-btrfs@vger.kernel.org>; Sun, 20 Dec 2026 07:38:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797781087; x=1798385887; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=2l4pg6bzn+M7fElYX5RryHnJ1fDWRLAallozrhqw+BI=;
        b=ZT7x57WoYbw0oC/EPc65SgjUY9WlcFs5xnNWonw0PXn3Q+KIDLyl5NdADPAucbRLnj
         pVc0YXHP4PGBm5P4OT2YypXNAZMZHc2gtBC+KfHiLr5UxuA53xhO9cyExpaZflMzslUC
         GAcbZfLc/E7pgzFVjDgJni6VmfdykBJtz/rgA2c4sxdIeDelz9TzADufu9k3iPtqZah8
         YCkYa8EKcJ0LOr0YGVwwMmDvniWYf/jpD9FtHPNH5Wg1dw5FUg/nGiw+o5R6DDZB3VhV
         C6blPKHh4oFJ00GklV+o76lsYY5kHKe64hVfAMq1HfpN5WIdYSGSMqj+huG0FGVUUuuJ
         cOKg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797781087; x=1798385887;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2l4pg6bzn+M7fElYX5RryHnJ1fDWRLAallozrhqw+BI=;
        b=PdhUZWshygMU8Y/SqV6UhD9j5bVyMiMp0wHOtEaXJn9oPCety2wwWJwnzkLDowAUTb
         ocfCM5Q3ITk6Zbgas9qN5RAA14FJo72iCJ03+xRDmWAjoiCwSKQcwX0qmSmadEtpN6zQ
         ZvSsHbZPccvRExd+iaO5CKiHezzcCN+0B8PHq+eQEU00JEHqbPBUpR7wEyvshrQ/cQSK
         DZYYVr47/LGYnUgFxb2zFPBCZV7onUvoF4PRd/P9ncSf1yvKbBgNqYysR6SMco1CxrY8
         abHlA78YJgJJVeBrQgHdtj3qvs5C3pMSeYHddC0bvxO+flAAQ6UvHzGCiwvVxmReiQX2
         +vmQ==
X-Gm-Message-State: AB4q+uFcHLssUXp/wWwgzyltBecaeoPkwsxVbkcqXR43a/R2AvMRkxbW
	14HZ0FHNPL9ig4wtzsx0zlwtswAO0AgahRlmfCpEJypNs5RF+vAAbHY+jUp86g==
X-Gm-Gg: AZFdTZdFxwRZnJrPZN44W9NVNiI8sauQPKc0Q+7g4BHHps4mvRd9VfFpiJC7bj0by0q
	DO+etKGtn6TTfAbE7m9uEzeYwbHnvRFkf+ALTOFc3Kusl4RewgZTWCFW+rvSLvH95MBavYNHeif
	0ynMVKmTnfV+qzfzY/VBmmUBulz1cI2jlX50CzEA9pGjRfPZ4C9mNWzwfRzO3I8oYCagemZPvYi
	AtPgGevs2z1Vh9Rxau1oxNN9GXBc5urJgHEfUKxTlI33PE7I53Ffn8OeUKPttda/FvYHBxbfTP6
	e9g/QYXosnLli7BH+IHnRlLyXs/doG5zUNW8wIgRkoaSyqkK7xQWeauXgOX+rU0Z2bKHpOfb6bY
	LfM4dAwPbLNELdED1dnJiixDYTrHvaAELyhXdheRN2+tG5hK7QCJ9Tr+3YUHZDuwO66j4eZaMFO
	/Ilw99XRcmcnfhNbKH7KE3hsPT0/J4hFOOhEGX5v6sG2/AQQ2wcRVZT4I+9ygXqP8nyYihvXl/s
	4cxUaCPMAfH81XcXSBBeER7gtuds4D1QG0ZOAS0GSXBFzsYZbbodcFwVFOE4LWKKhO0nPuU4d5t
	WdCnJAK+ii6ngbTyibkNHzNK8+OdN/gCBWtAdPPAP4lpzvOu8UVf4LgYfpjvvaRpPRQMauoWcCf
	QhMX7LpGKGgnq1uGaq87tfc497FXn/6XvG3CAbWunHsza7g4Ndw9ROKy/MmRHqN4=
X-Received: by 2002:a05:600c:3e15:b0:4bd:c0f3:c07d with SMTP id 5b1f17b1804b1-4bdc0f3c2eemr15828595e9.6.1797781087380;
        Sun, 20 Dec 2026 07:38:07 -0800 (PST)
Received: from Arbeitszimmer ([2001:9e8:db20:1100:ea35:878b:3ab4:9833])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae2e934bsm145557645e9.3.2026.12.20.07.38.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 07:38:06 -0800 (PST)
From: Christoph Berliner <caberliner@gmail.com>
To: Qu Wenruo <wqu@suse.com>
Cc: linux-btrfs@vger.kernel.org
Subject: Re: [PATCH 0/2] btrfs: introduce a new experimental feature, RAID56_VSL
Date: Sun, 20 Dec 2026 16:38:05 +0100
Message-ID: <20261220153805.576645-1-caberliner@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <cover.1788417288.git.wqu@suse.com>
References: <cover.1788417288.git.wqu@suse.com>
X-Mailing-List: linux-btrfs@vger.kernel.org
List-Id: <linux-btrfs.vger.kernel.org>
List-Post: <mailto:linux-btrfs@vger.kernel.org>
List-Help: <mailto:linux-btrfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-btrfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-btrfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-btrfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/mixed; boundary="===============1030681357304117556=="
Content-Transfer-Encoding: 8bit

--===============1030681357304117556==
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit

Hi Qu,

I tested this series in a VM on top of d9d80a859b (7.3-rc1 time) plus
890e2e8ea110. Two hunks needed manual porting (one was only an added
ASSERT, which I left out). I found no mkfs support on the list, so a
small helper sets the incompat bit and data_size in the super blocks
after mkfs.

Write hole test: three loop devices, data raid5, metadata raid1c3,
nearly full fs with many holes. Old files are committed, new files are
written back without a commit, a crash is simulated by mixing device
images from before and after that writeback, then one device is
dropped and all old files are verified. To emulate the missing chunk
type I set BTRFS_STRIPE_LEN to 32K in kernel and progs, so a full
stripe is 64K with 3 devices. That is a hack, only valid for 3 devices.

Cases with lost committed files, out of 54 (3 rounds of 18):

  stripe  datasize  lost
  64K     none      36
  64K     64K       24  (expected, chunk type missing)
  32K     none      16
  32K     64K        0

A random write load and reads with each single device missing were
fine at datasize 64K (3 and 4 devices, 64K stripes). Not tested:
raid6, scrub, balance, real hardware.

writehole.sh and vslset.c are attached. I would be glad to run the
same test on the chunk type patches when they are posted. The scripts
and the porting were done with the help of an AI assistant (Claude).

Thanks,
Christoph

--===============1030681357304117556==
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="writehole.sh"
MIME-Version: 1.0

#!/bin/bash
# RAID5 write hole test. Run as root in a throwaway VM: it detaches all loop
# devices. Needs about 4G in $D and vslset (gcc -O2 -o vslset vslset.c) in PATH.
#
#   writehole.sh [datasize]     without datasize: plain btrfs raid5
#
# Old files are committed on a nearly full fs with many holes. New files are
# then written back without a commit. A crash is simulated by mixing images
# from before and after that writeback, then one device is dropped and all old
# files are verified.
DS=$1; D=${D:-/tmp/wh}; M=${M:-/mnt}; N=3; mkdir -p $D

attach() { btrfs device scan $(losetup -f --show $1) >/dev/null; }
for round in 1 2 3; do
	RANDOM=$((round * 1000))
	umount $M 2>/dev/null; losetup -D; rm -f $D/*; devs=()
	for i in $(seq $N); do
		truncate -s 320M $D/d$i; devs+=($(losetup -f --show $D/d$i))
	done
	mkfs.btrfs -q -f -d raid5 -m raid1c3 "${devs[@]}" >/dev/null 2>&1 || exit 1
	[ -n "$DS" ] && { vslset $DS "${devs[@]}" || exit 1; }
	btrfs device scan >/dev/null
	mount -o commit=900 ${devs[0]} $M || exit 1

	for i in $(seq 300); do
		head -c $(((RANDOM % 30 + 1) * 4))K /dev/urandom > $M/a$i
		[ $((i % 10)) = 0 ] && sync
	done
	sync
	for bs in 1M 64K 4K; do dd if=/dev/zero of=$M/fill$bs bs=$bs 2>/dev/null; sync; done
	for i in $(seq 300); do [ $((RANDOM % 3)) = 0 ] && rm -f $M/a$i; done
	sync; btrfs filesystem sync $M; sleep 1; sync
	(cd $M; md5sum a*) > $D/sums
	for i in $(seq $N); do cp --sparse=always $D/d$i $D/old$i; done
	gen=$(vslset -g $D/old*)

	for i in $(seq 60); do
		head -c $(((RANDOM % 12 + 1) * 4))K /dev/urandom > $M/b$i && vslset -w $M/b$i
	done
	for i in $(seq $N); do cp --sparse=always $D/d$i $D/new$i; done
	[ "$gen" = "$(vslset -g $D/new*)" ] || echo "round $round: committed, not valid"
	umount $M; losetup -D

	cases=0; bad=0; lost=0; ctl=0
	for mask in $(seq 0 $(((1 << N) - 1))); do for gone in $(seq 0 $N); do
		btrfs device scan --forget
		for i in $(seq $N); do
			[ $i = $gone ] && continue
			src=old; [ $(((mask >> (i - 1)) & 1)) = 1 ] && src=new
			cp --sparse=always $D/$src$i $D/d$i; attach $D/d$i; last=$i
		done
		mount -o degraded,ro $(losetup -n -O NAME -j $D/d$last) $M || { echo "mount failed"; losetup -D; continue; }
		n=$(cd $M; md5sum -c $D/sums 2>/dev/null | grep -vc ': OK$')
		umount $M; losetup -D
		# Controls: no partial write, or no device missing.
		if [ $mask = 0 ] || [ $mask = $(((1 << N) - 1)) ] || [ $gone = 0 ]; then
			ctl=$((ctl + n)); continue
		fi
		cases=$((cases + 1)); lost=$((lost + n)); [ $n -gt 0 ] && bad=$((bad + 1))
	done; done
	echo "datasize=${DS:-none} round $round: $bad of $cases cases lost old files, $lost losses in total, controls: $ctl"
done

--===============1030681357304117556==
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="vslset.c"
MIME-Version: 1.0

/*
 * vslset <datasize> <dev>...  set the RAID56_VSL incompat bit and data_size in
 *                             the super blocks of a freshly made fs
 * vslset -w <file>            write back file data without a transaction commit
 * vslset -g <dev>...          print the super block generations
 */
#define _GNU_SOURCE
#include <fcntl.h>
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <unistd.h>

/* Offsets inside struct btrfs_super_block with the RAID56_VSL series. */
#define OFF_MAGIC	64
#define OFF_GENERATION	72
#define OFF_INCOMPAT	188
#define OFF_DATA_SIZE	612

static uint32_t crc32c(const uint8_t *p, size_t n)
{
	uint32_t c = ~0U;

	while (n--) {
		c ^= *p++;
		for (int i = 0; i < 8; i++)
			c = (c >> 1) ^ (0x82f63b78 & -(c & 1));
	}
	return ~c;
}

int main(int argc, char **argv)
{
	const off_t super[] = { 65536, 67108864 };
	uint8_t b[4096];

	if (argc < 3)
		return 2;
	for (int i = 2; i < argc; i++) {
		int fd = open(argv[i], O_RDWR);

		if (fd < 0) {
			perror(argv[i]);
			return 1;
		}
		if (!strcmp(argv[1], "-w")) {
			if (sync_file_range(fd, 0, 0, SYNC_FILE_RANGE_WAIT_BEFORE |
					    SYNC_FILE_RANGE_WRITE | SYNC_FILE_RANGE_WAIT_AFTER)) {
				perror("sync_file_range");
				return 1;
			}
			close(fd);
			continue;
		}
		for (int k = 0; k < 2; k++) {
			uint64_t v;
			uint32_t d = atoi(argv[1]), c;

			if (pread(fd, b, 4096, super[k]) != 4096 ||
			    memcmp(b + OFF_MAGIC, "_BHRfS_M", 8)) {
				fprintf(stderr, "%s: no super block\n", argv[i]);
				return 1;
			}
			if (!strcmp(argv[1], "-g")) {
				memcpy(&v, b + OFF_GENERATION, 8);
				if (!k)
					printf("%llu ", (unsigned long long)v);
				continue;
			}
			memcpy(&v, b + OFF_INCOMPAT, 8);
			v |= 1ULL << 18;
			memcpy(b + OFF_INCOMPAT, &v, 8);
			memcpy(b + OFF_DATA_SIZE, &d, 4);
			c = crc32c(b + 32, 4096 - 32);
			memset(b, 0, 32);
			memcpy(b, &c, 4);
			if (pwrite(fd, b, 4096, super[k]) != 4096)
				return 1;
		}
		fsync(fd);
		close(fd);
	}
	return 0;
}

--===============1030681357304117556==--
