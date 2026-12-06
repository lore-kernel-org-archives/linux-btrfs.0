Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796577088;
	b=Xo1qADB6j/UjopS4uNQDasWizUmQwvw6D0Obl3wsvPxOkUEuVZJVr5DFrxcImzxyORS0
	 kLr4PIzn9JRhTPlsEBGf1hqjtf5n7t5O9nwQkEAq0xLcckCnuP0QsRphkNWypP+OFJlc+
	 28xqH27Z6qxGBAVkul6HSxBjRJl52Tvb9PJF/c2Y0rp8SuhEWvgcpaG/dlg7Y0mgmNbr/
	 kXm+Fyj8ve7J8YEKELJGR5ykca3wyDkRdlpG/F1FYVG7bFk2c+Mdr+48MzLugVQAwaOfk
	 WHguBdwCYz+mA9m5pXFHgQt/e0624k0dJvKM1wsYF1NXgrPid7xQ9J32C9Dv584kc4g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796577088;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=YYtQjCSqezQSwg414FhsT72m350msXZSFyeSGn5NxF0=;
	b=IIWMyvEv9Gyxv2drXOni3HPuV+K4PzaHw64Zqmh3Eg7hLHWmZEEOyMlU/H+kW9qpARrF
	 Bev9vmow06xam+HfNkxm0f0NJcw54rUlI8U8YF3VvgP//SuIPNLhTkbMzIfgpUiTVmHcg
	 1minSbPxZrSIhFaIOINS9o1Y2CDkpl9UmyPZYY8CQMe6Zi9bwuC2BcoZ/UaD9sam5aJmD
	 yMbhDwSN4ivDomdTFmnl6wDdYHBfW1o850UB7uGjrA0TbC5YtV4T0GKhIla3piY6VcfjI
	 LBBEH3Xf0t1bEN6pr8SNL6icGrG6ib3n++TVmk7ESCvm16zKYQxuO6ZWUegtu24K4xQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dd0jjCwJ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.50
Received: from mail-ed1-f50.google.com (mail-ed1-f50.google.com [209.85.208.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E301A606A326
	for <linux-btrfs@vger.kernel.org>; Sun,  6 Dec 2026 17:11:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E301A606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dd0jjCwJ
Received: by mail-ed1-f50.google.com with SMTP id 4fb4d7f45d1cf-6b86fcbd647so3634895a12.1
        for <linux-btrfs@vger.kernel.org>; Sun, 06 Dec 2026 09:11:27 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796577086; cv=none;
        d=google.com; s=arc-20260327;
        b=FHip+xJv19LuSJoms57BFBBBYs6YBqA4xIfIyy61o9RARn0lvOhf3hdiJirBXEIdjB
         jmFNCpJtsFu3e0wR7k9OD1t+0h5QxoDB0SEyQNJU4DjfnYRsI6ANZBL7jGidXa8IG/PM
         k7vIxjp1JvAWvHSIDYd04za+Cjw65/Lmv8rHdWecjEHG4pEQvO1AgjQcTB3d0v6JZFK3
         NjGbDXZt/OAfLNxwpzDSXbRptMcbdf8m870eHDTzB2dE8+xApI2YWyuynMXhgHs+dVMd
         uvlK5X88hL8wy1VBA/NVyS+co7mCXztZDtMZblozO7wqxl4w2NkK//I2DUOyxMgVnqdZ
         3JMQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=YYtQjCSqezQSwg414FhsT72m350msXZSFyeSGn5NxF0=;
        fh=Te2TIL9T5fIPvENURtt2ZChbNtlfrVSdtaf5w1pwQdo=;
        b=K9bxoSbuNcpiXQTMZZhH1VdesaV/I/eCX+VM1Qp+D37ZPEQW90cW8IJEKTFcv2JzyE
         zAppQy21CkQJ+sQtR3M4pHa7txGrDtR7WJuf+A2uAVzgPTy9TQ1nCxr/M9ZtTaxWbEBO
         FLxrJPYRZ4emTTmBgjVoqvMINLhVTsyZbB7hRTTjuquNPPH/7zsYaZY3WEEURM+ka3w3
         BHzLkgmZK/J2cZ8+JR2AgoP6kqfsYu2iXgMw56D55AjCv9CpasSsklf65Q/8TjCpvnbp
         B+H3ycB9veGqHeI/XDNLQGE2TJZaEwfhsiOHRuKjA3++Fob/40qD6Bmw3YGQ2HKVHe/D
         2s7Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796577086; x=1797181886; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=YYtQjCSqezQSwg414FhsT72m350msXZSFyeSGn5NxF0=;
        b=dd0jjCwJc0dBSr5O9/RqadGfN4qmOf9ImCnV9DMSbjGek6SiuSIMF3xGF4a2XqPRfa
         l1wWQCig5lPD+pMQqOmvDm68huzIhsBzPezlhvRpSLyW/eQFxt4ObtoPkDEYq0ny1NVE
         Dc7Dw+pbeiQiCM8V3wGLnUvc9KF99k4k9QfG7W2xSjUkUar9+4VeJvfIaV9UvOeL9FLP
         gqpGrq5AtMe+uHNIX3yhcw1wVq49EjDiSh+1HHgqI9m3pToXZQhHMZMNuszbCIIqtxTz
         J9E9wu8ZELNLWIkTFyJ2XwTYFc2vH9s21mvPE2O/1zBWXs/WbnBAMg/tph0RqHRB1YhC
         W6Sg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796577086; x=1797181886;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YYtQjCSqezQSwg414FhsT72m350msXZSFyeSGn5NxF0=;
        b=PltlQZ9C5xUJ9vGcRCOKp2Yw+YozTQ+vakZaUpUz7PIFfvwhRrQ4RAKwJbILumfHiu
         wHIdscmpMDmIXKhGvSW6b4Bj/4qjwaGb3VA/yelq79+uLRdA+HxoNgSuzGGrGmQYNrn8
         wIYvXvqtl20FM9C22K9/wz0J0RZLS8NFJO9pvykbLHOpIOcGWlYhVEpSdUOScCUFiJD+
         tgJFADDC850tvJXsN7070shKaPPEGHBQhL7UtGgObYy0hV/2ix33xx9RTUeg/YV0lBDN
         o3PtHJlUimbXtUI13S+GsGrfs4t6VraNVuni/rcFGk86e54nuy2tnMi8jLSp/mUR21z3
         gosA==
X-Forwarded-Encrypted: i=1; AL+hErH9rsjiBrTyM8tymi1uzraWwcbV9FEgKjv06S2OBKjDKiMef21vm7xFY6UVbnlLwow4Rv8bRabqnImDWw==@vger.kernel.org
X-Gm-Message-State: AB4q+uHQ6AaGpADLvMtocS5T9/fQ7crfbs6qhcWP9htYCCU7rw52x1hW
	Cg6e4Exo3K2dysIHChSyJQR45J17bVpP2BBmP8P2IeZvwgRby0Bh1CABqLI1r0v49m8q+Fy3/Qh
	CX1NjeYUfLOOaleS9obwVwXwJ2l34qhI=
X-Gm-Gg: AZFdTZcgvsNVoDf4bSFq2e//OJ1KyCUjKLBVVRYmpnXqG1zeu/6egZAu9jQA4MVLBc8
	Rh8n36Td7WXgeLazpeg+Zbe0uKFECfb138f73FExQ8MdxyzXGlnbDEXKTY0uEJgw/mAv9waOYcS
	fot3Wq07z/l8+OoQDFgedK+yEriNsC972ZaydiS3siNTFmbXxvTOfMGdP4zfyUN3RJJSjN9DDVZ
	nNp/74aoeCOEchn/APYxGkFNXUGH7KrzY1b/ejVUPSeq89syehT0N4LL7LWHCH997ukzwN/BPbt
	a0slkt6Jb8sI5RyvepydM57qmsBbnK9EkIKZFG2Gx+My70yc9a3o6kJ+NmWwK1E7MSI1DMNoLId
	KokVFVHyfzt8DCZoplBa4RbLQjl2cxwnWSucJM/+iYOWT8eTK3qr2M84tCBrskyazvutmcDg=
X-Received: by 2002:a05:6402:c706:10b0:6b4:8b1e:2866 with SMTP id
 4fb4d7f45d1cf-6bc9c6bc994mr4237274a12.16.1796577086006; Sun, 06 Dec 2026
 09:11:26 -0800 (PST)
X-Mailing-List: linux-btrfs@vger.kernel.org
List-Id: <linux-btrfs.vger.kernel.org>
List-Post: <mailto:linux-btrfs@vger.kernel.org>
List-Help: <mailto:linux-btrfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-btrfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-btrfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-btrfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261205142411.164484-1-koray.fra@gmail.com> <20261205142411.164484-9-koray.fra@gmail.com>
 <CAOQ4uxjAnmyUak_MqGdRP1yGM29exm6UaK25vBRfXfTXerNVaQ@mail.gmail.com>
In-Reply-To: <CAOQ4uxjAnmyUak_MqGdRP1yGM29exm6UaK25vBRfXfTXerNVaQ@mail.gmail.com>
From: Amir Goldstein <amir73il@gmail.com>
Date: Sun, 6 Dec 2026 18:11:14 +0100
X-Gm-Features: Aa3M54pltGY74ln3v9ltAyP7zN7kvqiFKu_b6MVcyL4Qkfz5NLe0dDuJclxmzzI
Message-ID: <CAOQ4uxhyGgr_vwT=QaZ7-1r_PLuCQm9538dzO1yHpEoEkz9W_A@mail.gmail.com>
Subject: Re: [PATCH v5 08/12] fs,overlayfs: add fileattr masks support on get
To: koraynilay <koray.fra@gmail.com>
Cc: Namjae Jeon <linkinjeon@kernel.org>, Hyunchul Lee <hyc.lee@gmail.com>, 
	Jonathan Corbet <corbet@lwn.net>, Eric Biggers <ebiggers@kernel.org>, 
	"Theodore Y . Ts'o" <tytso@mit.edu>, Jaegeuk Kim <jaegeuk@kernel.org>, 
	Alexander Viro <viro@zeniv.linux.org.uk>, Christian Brauner <brauner@kernel.org>, 
	Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>, 
	Chuck Lever <cel@kernel.org>, Jeff Layton <jlayton@kernel.org>, Jan Kara <jack@suse.cz>, 
	Alexander Aring <alex.aring@gmail.com>, "Darrick J . Wong" <djwong@kernel.org>, 
	Andrey Albershteyn <aalbersh@kernel.org>, Miklos Szeredi <miklos@szeredi.hu>, =?UTF-8?Q?Pali_Roh=C3=A1r?= <pali@kernel.org>, 
	Lauri Gates <lauri.gates@gmail.com>, Christoph Hellwig <hch@infradead.org>, Dave Chinner <dgc@kernel.org>, 
	linux-btrfs@vger.kernel.org, linux-xfs@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-fsdevel@vger.kernel.org, 
	ntfs@lists.linux.dev, linux-nfs@vger.kernel.org, linux-api@vger.kernel.org, 
	linux-doc@vger.kernel.org, linux-unionfs@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Dec 5, 2026 at 10:42=E2=80=AFPM Amir Goldstein <amir73il@gmail.com>=
 wrote:
>
> On Sat, Dec 5, 2026 at 3:25=E2=80=AFPM koraynilay <koray.fra@gmail.com> w=
rote:
> >
> > Add transitional get_only_masks selector in file_kattr for filesystems
> > that want to advertise their read-only mask on GET but don't want to
> > receive masked requests on SET.
> >
> > Use it in ovl_fileattr_get() to ask the VFS for unmasked SET if the
> > underlying filesystem returns masks on GET, otherwise ovl_set_protattr(=
)
> > treats fa->flags as the full set of flags and clears IMMUTABLE/APPEND.
> >
> > Signed-off-by: koraynilay <koray.fra@gmail.com>
> > ---
> >
> > Amir, is this commit message correct?
> > This is what I understood, but I'm not 100% sure.
> >
> > I wanted to mention the actual bugs fixed, but since I haven't
> > understood them that much I didn't want to just leave the robot's
> > explanation in the commit message :D
> >
>
> It's ok that you framed it as an API patch which ovl uses, but in fact
> there are no other users in-tree at the moment, only a future one,
> so we can frame this the other way around, as a property added to
> solve an ovl problem:
>
> ovl: do not accept masked fileattr set requests
>
> ovl_fileattr_get() reports the real inode's masks as its own.
> When the upper filesystem supports masks, the VFS would send
> overlayfs masked set requests, where fa->flags only contains the
> flags selected by fsx_xflags_rw_mask.
>
> ovl_set_protattr() treats fa->flags as the full set of flags,
> so for example chattr +d on an append-only file would clear the
> append-only flag. The VFS CAP_LINUX_IMMUTABLE check does
> not catch this because the request does not select APPEND.
>
> Add a transitional get_only_masks selector, and set it in
> ovl_fileattr_get(), so the VFS converts masked set requests to
> unmasked set requests before calling ovl_fileattr_set().
>
> Reviewed-by: Amir Goldstein <amir73il@gmail.com>
>

On second thought, after seeing your answers about failing overlayfs
tests, I think that overlayfs should not report masks at all, instead of
reporting the masks of the real inode with get_only_masks.

The masks of the real inode do not describe what overlayfs can do:
overlayfs implements IMMUTABLE/APPEND itself in overlay.protattr,
does not allow changing CASEFOLD, and before copy up the masks are those
of the lower inode. This would also take care of "bug 3".

So in ovl_fileattr_get() something like:

/* overlayfs does not support fileattr masks */
fa->has_masks =3D false;
fa->fsx_xflags_rw_mask =3D 0;
fa->fsx_xflags_ro_mask =3D 0;

This should be done in the patch that introduces the vfs interface.

Then, this get_only_masks patch keeps your original v5 commit message,
without the overlayfs part. It should document the future user f2fs with a
link to explain why it was added without an existing user.

Thanks,
Amir.
