Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796644182;
	b=IyQcWjvV4bWSLxAAPyrxj4fpofCd3cxIv6SGYFOFsYU832KUXQ5o8rCzfGrrC16q3wia
	 ahTOnK9vloQgXBcAeQ/OJXZ8gdWPbt5eRUadxSnf8x7NfB4pJFBpRgrqJrO+TX2HCh2x7
	 oRce+xrGfpBxsuc+Tul1Q3P2homldZVjmEpD4a8qP14oCfg6/NLYqEW3f1BzZPqXcdXn+
	 KLbMrHNaWXJvQM2WZ9uUKBSnm++aXfYJPdp1stT9mYCutz/OmGKzpJcY+lPzihhz0ohWl
	 BhMstYWOxE4Lnk8t6SfmbyqVlwxYAbrq5HAREtDllxl/D9zvGrYMqQ3VTVf81PAK4EA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796644182;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 Content-Transfer-Encoding;
	bh=Wyi/JwS9Rxdopx09Hs7CNRbrGdX78DiaSGrQiUJWEoY=;
	b=XhAmIrnkRWXyQge84tfsJCwrZnKsjcn3uapCxhZvSINRoQh+NHSuMzOUAQI/PF7JmZBF
	 rQNb4QdBhrGpwRp2vepBiQOL3l/CYzqIQRdLebCD7WWhz/O3+piMFDimKI3K09r6TLkkp
	 LKsOh8mjqFHasapuGuvPhPLyEsXqv2zawXbOmuQ/B4QjUYQkZhOjs4oJO6lw1zMBY70Hk
	 VRjSI6l1VFpsZ/kK+wKsXDldJRDTEdMp94Nqe1pXIGZ4zfgW1etAmIwyCb9IQUyBPoWeP
	 rZ+b7NrYQDPw5g8GQxNcIEs/jlExQMzlDofPNEVhymf7aTevy4FHr/kLst9LXs+zVYA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="MP/JxV2H";
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.131
Received: from mail-yx2-f3.google.com (mail-yx2-f3.google.com [74.125.224.131])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9CAA606A326
	for <linux-btrfs@vger.kernel.org>; Mon,  7 Dec 2026 11:49:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E9CAA606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MP/JxV2H
Received: by mail-yx2-f3.google.com with SMTP id 956f58d0204a3-67eb1a27e56so1232039d50.0
        for <linux-btrfs@vger.kernel.org>; Mon, 07 Dec 2026 03:49:41 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796644181; cv=none;
        d=google.com; s=arc-20260327;
        b=M5kXkbBzYczmeGHRj0BLOa07IfHz84Q7YUvA2BPln8DuKnFEWyVg6Ju2ens6EfbYfd
         GEHm50ZMcgKfvNIgjA72ae23weh9DpNpgOx8h5BMH+vNgGoslAJxdWs9xttboqj+XtME
         eIn9kIlgxyw0+3dBRd8NecG1qDrj4QlQWkllLdO5bxjZGHZu8liR1lDaM+z9Q8aos5pY
         6Jt0Ih3TbHYwjFmUxTJe3C3wEMrcxy5N9c6thD/PAbWcsWcTF8U+5n6LB0fS/mdkkMZC
         1yg79ZWmBKlx+9Msmv2tjqN7w9OSTs8UQPVcelz8HDlplTkTM9qHb7oRpTmNQsLldx2c
         UJDg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :mime-version:dkim-signature;
        bh=Wyi/JwS9Rxdopx09Hs7CNRbrGdX78DiaSGrQiUJWEoY=;
        fh=KmFjKixD4DUm8X9pg4JD9VPOtaVYGmDIHKqO5m3qeY4=;
        b=kFMnmNUhbZaOItKO/Xn5fPmhQjuefJzw+934a1pT0M73NsT98L7k9MZ8FD8UCMUHgP
         PIaZkgWEteVrXUIXpdEGa7JoOyUAuV2eiWYClernwVTcatxiNwpbFL6LFAwbSkSmiGGl
         aE5w2cIc/8c8qdJvmtBI99qb+7IBzJ3Fd/gu2fXC8wHCS6anoar5IBC66IWewEqmckoC
         hxLdV9jgu7XWo9PnFroPIgQo8zh8LBEH3oPzljU5ugPTit3q68fEq5snFvV061TUs2MN
         +VclBAfJBmgqrKzrPWGAMP4B3BlKVPre7z6wISWOB9Fiwe7wR4YwmaX1qiH1w2GkauSo
         eyJA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796644181; x=1797248981; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Wyi/JwS9Rxdopx09Hs7CNRbrGdX78DiaSGrQiUJWEoY=;
        b=MP/JxV2HX+ovEI1EV7Y9yUJVKn0lCgTthpWqAOmiBsSfRD0HNXfaj7J3Pdh72tHehF
         ewiaWhZftVQ4LVpFm0UQNTHSYtMSKdIgRDjcX7VWrXCNWzXuC8/SBLsnOA3Jl7y+wakL
         PF3xpaDl/dImgr+F4CkcDm3/ybZ/GHlOtwzCzUJzkP7BO8yxN8lANcqcqWVB8rZ+3dsi
         xVgCcfEp2ZlXqtK1wz/f/lU8+aMAh05oq8ZkJgGQDrieapyK9NLHm0mLTIOK/3Dfy+PR
         PC6pKrN7UexF2dUj2sQFizRNP7HCEjI5nuKvRUtIedhaPdFgtpkgrgUx39yTj5FFxCyz
         ecjQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796644181; x=1797248981;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Wyi/JwS9Rxdopx09Hs7CNRbrGdX78DiaSGrQiUJWEoY=;
        b=X7ax+KLOFFwx/2T6AdBAO41VUHa9efwzMtcUufpEdByt0bUsVFqAY9Hxdk8hXh+MlV
         k/jAwsfSz2AQuWqi/tAS6Hwy6R4PgsS9nF80JYA/aB7BVX25Fe7G74k6RC9Ypz8hdZxl
         MMkGpdKyFaQElqqe0vvGx5T83sFo9ScQJi6VBL7tk0pzDOC+fmMY8Thk45G6+2UKHaTu
         zHx0gpgckThPsFrfyPRyPtFs1mfBrD1H2bBqzhRb1w+tAsg0kqE2zaNw16UyVwfZvxpC
         RWfFfKBfQjkhCdUKuzL7w8rmzPW6r2bL6CKFSt/Fji7vO0sPqDJwo0e7FcyxQUIixPhq
         0M4g==
X-Gm-Message-State: AB4q+uF1etnS2RfTx2oIcIJtjt0rEon0Y15CPZh3c1vjg29xcXcpHgq2
	qQd75Qm5/wTeWDDBj00h2xr5KWJNP6JxkL2NOJQKn6P2D2QnDkqLoEQ1JGKQ4cDCOkZ6Pfa6fQT
	d5a1Hha2I5fzNtWXrrM7OqOkrsG82nDFnlW0O2iQ7M8Hp
X-Gm-Gg: AZFdTZeofYvnoHrESV1lxPmX1e/TaRZiqT+SvUuTymUjpegz8i5WMaz3wtVL3iGmcqi
	HLvo0Lpoc46G/IpbfsEWXdaWjYxtmFUmlKTASBFw89tVJNWXb4NulGsFz3H1cB4iXk5Vul75tw/
	+cCTLjH9nrhgTzE6RR7gn0lG+AWWUoQ4W1a9S395LiOVWYWT/pA9sz+IaFTPCk6+l6jaxQ/gzrQ
	LzJUmRnnVFIMMFt6Ie2G8Inos9kjWB+MofT8XL/P0fb0n/SspiFUj4awDzXsLo8M5qBcPEz5ytt
	YGCgRy0lP4m50N0Sn/I6O3kBOUSrrYzoRdV841fLvGL1PFVuIRuQy52amPuz4tPLFDwGKeMY7Sa
	kRwiTmpz9s28bO7yF/EjebUoHQkFVcuO9KKuBz4vd3cnAYGpCtHUGUwlI1YAyV8m6iMp0GoU719
	gkvj6iTpOdfTVEe+WfQu5gRmulQDqUOYkc+n+ghOm1Ll73kbHAsjPxQiEPjtf/lrlWQsXdF85YY
	pAFFBcl66Q=
X-Received: by 2002:a05:690e:488b:10b0:67d:a6fc:6bb5 with SMTP id
 956f58d0204a3-67f72413574mr3086992d50.57.1796644180674; Mon, 07 Dec 2026
 03:49:40 -0800 (PST)
X-Mailing-List: linux-btrfs@vger.kernel.org
List-Id: <linux-btrfs.vger.kernel.org>
List-Post: <mailto:linux-btrfs@vger.kernel.org>
List-Help: <mailto:linux-btrfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-btrfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-btrfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-btrfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Yifan Deng <cucdylandeng@gmail.com>
Date: Mon, 7 Dec 2026 19:49:29 +0800
X-Gm-Features: Aa3M54rUxlfuT-AukpgXXfH0qdOFmGdTK7UjDELsmgMCDOnlU3yyhqj5LRTQmgU
Message-ID: <CAK7HTmLbZaS1oyVydNe+Gqy3TqVCATcwZ8v=YCcEeCK-P1FW9A@mail.gmail.com>
Subject: Re: [PATCH v2 0/3] btrfs: qgroup: various fixes to complex
 multi-level qgroup corner cases
To: Qu Wenruo <wqu@suse.com>
Cc: linux-btrfs@vger.kernel.org, aisec@cuc.edu.cn
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Qu,

Thanks for the quick v2 series! I applied all three patches onto
v7.4-rc6 and tested them in QEMU (with KASAN enabled) across a matrix
of cases:

- Original rfer !=3D excl reservation leak and underflow reproducers
   (using top-down hierarchy setup for the leak case)
- Top-down diamond DAG (0/5 -> {1/1, 1/2} -> 2/1) rsv add/del,
   excl add/del, and level-skip shortcut (0/5 -> 2/1)
- Combined shared-extent (rfer !=3D excl) + top-down diamond DAG rsv
   add/del
- Non-leaf childful assign and remove rejection (-EINVAL, existing
   relation preservation, and clean unmount)

All reserved-space (rsv) leak/underflow tests and the childful -EINVAL
checks passed cleanly with zero unreleased-space warnings across
unmount/remount.

Feel free to add:
Tested-by: Yifan Deng <cucdylandeng@gmail.com>

While testing edge cases, I also noticed one minor corner case and two
small nits, sharing them in case you'd like to fold them into a v3 (or
handle the corner case separately):

1. Stale childless qgroup rfer/excl underflow when INCONSISTENT

Patch 3/3 checks !list_empty(&member->members), which ensures @src has
no children, and patches 1/3 + 2/3 properly clear @src's rsv when its
children are detached. However, if @src's leaf children are detached
while having shared extents (rfer !=3D excl), @src becomes childless
while still retaining stale non-zero rfer =3D=3D excl under INCONSISTENT.
Subsequent parent removal still performs rfer/excl subtraction in
qgroup_try_excl_accounting():

   1) Assign 1/1 -> 2/1 and 1/2 -> 2/1; write a 64K file in 0/5 and
      rescan (0/5: rfer=3D81920, excl=3D81920).
   2) Assign 0/5 -> 1/1 and 0/5 -> 1/2
      (0/5, 1/1, 1/2, 2/1 all have rfer=3D81920, excl=3D81920,
      INCONSISTENT=3D0).
   3) Create a snapshot (0/256) of 0/5 and syncfs
      (INCONSISTENT=3D1; 0/5 becomes rfer=3D81920, excl=3D16384; 1/1, 1/2,
      2/1 remain 81920/81920).
   4) Remove leaf relations first: del 0/5 -> 1/1 and del 0/5 -> 1/2.
      Since 0/5 has rfer !=3D excl, rfer/excl updates are skipped, leaving
      1/1 and 1/2 childless with stale rfer =3D=3D excl =3D=3D 81920.
   5) Remove parent relations (allowed by patch 3/3 since 1/1 and 1/2
      are now childless):
      - del 1/1 -> 2/1 drops 2/1 to 0/0.
      - del 1/2 -> 2/1 hits both WARN_ON()s in
        qgroup_try_excl_accounting() (inlined into
        quick_update_accounting()) and wraps 2/1 to u64 underflow
        (persisted across unmount/remount):

        WARNING: fs/btrfs/qgroup.c:1565 at
quick_update_accounting+0xab7/0x1200
        WARNING: fs/btrfs/qgroup.c:1566 at
quick_update_accounting+0xac6/0x1200
        2/1 rfer=3D18446744073709469696 excl=3D18446744073709469696

(The same underflow also reproduces if {0/5, 0/256} are placed under
both 1/1 and 1/2 followed by a clean rescan, and then the leaf
relations are removed before 1/1 -> 2/1 and 1/2 -> 2/1.)

Note that rsv is NOT leaked or underflowed here and qgroups are already
INCONSISTENT, so this is a fairly rare corner case. Still, skipping the
rfer/excl arithmetic when INCONSISTENT is already set would avoid these
WARN_ON()s cheaply, e.g. in qgroup_try_excl_accounting():

   bool fully_owned =3D !test_bit(BTRFS_QGROUP_STATUS_BIT_INCONSISTENT,
                                &fs_info->qgroup_flags) &&
                      src->rfer =3D=3D src->excl;

(with the matching check in quick_update_accounting() for @ret).

2. Two small metadata / commit-message nits:
- Patch 2/3 doesn't have the Reported-by / Link tags (and 0/3 & 2/3
   didn't Cc me -- just mentioning in case you spin a v3).
- Patch 1/3 commit message says "Rename @ref_root to @dst for the
   parameter list of qgroup_try_excl_accounting()", while the actual
   parameter is "u64 dst_id".

Best regards,
Yifan Deng


=E5=9C=A8 2026/12/7 17:20, Qu Wenruo =E5=86=99=E9=81=93:
> [CHANGELOG]
> v2:
> - Two new patches handling more corner cases
>    The last patch will even introduce a new rejection to handle cases
>    where we can not easily handle.
>
>    The second and third patches will address the review from Sashiko and
>    the reporter.
>
> - Update the reporter's name in the first patch
>
> v1:
> https://lore.kernel.org/linux-btrfs/ec6d89c8443c906939f472483bfb17027803f=
39b.1796621784.git.wqu@suse.com/
>
> Multi-level qgroups are never really proper tested, nor even evaluated
> for its usefulness in the real world.
>
> For most users, the only higher level qgroup usage is from snapper's
> default 1/0 qgroup, which accounts all snapshots, and easily mark qgroup
> inconsistent.
>
> However btrfs can support more complex layout, especially when more
> qgroup levels.
>
> One example is:
>
>          1/1 -\
> 0/5 -         - 2/1
>       \- 1/2 -/
>
> Then assgined 0/5 to 1/1 will cause all kinds of problems related to
> qgroup rsv.
>
> Patch 1/2 are going to fix problems involved in the above example.
>
> Another example:
>
>       /- 1/1
> 0/5 -         - 2/1
>       \- 1/2 -/
>
> Then assigned 1/1 to 2/1 is also going to cause problem.
> But this time it's more rare, and we can afford to reject such
> assigning.
>
> So the third patch completely rejects such assign to make my mind a
> little more peaceful.
>
> Qu Wenruo (3):
>    btrfs: qgroup: do not leak reserved space for
>      quick_update_accounting()
>    btrfs: qgroup: do not account twice for qgroups already reachable from
>      the child
>    btrfs: qgroup: only allow assigning or removing a childless qgroup
>
>   fs/btrfs/qgroup.c | 145 +++++++++++++++++++++++++++++++++-------------
>   1 file changed, 104 insertions(+), 41 deletions(-)
>
